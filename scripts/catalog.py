"""Build the catalog without importing or executing extension code."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import re
import stat
import subprocess
import time
import tomllib
import zipfile

REPO = "DEEIX-AI/plinth-extensions"
MAX = 20 * 1024 * 1024
CATEGORIES = {
    "themes": "themes", "iconThemes": "icons", "localizations": "languages",
    "snippets": "writing", "commands": "tools", "formatters": "tools",
}
ID = r"[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+"
SEGMENT = r"[A-Za-z0-9_][A-Za-z0-9_.-]{0,126}"
VERSION = r"(?:0|[1-9]\d{0,8})(?:\.(?:0|[1-9]\d{0,8})){2}"
README_NAMES = {"readme", "readme.md", "readme.txt"}
LICENSE_NAMES = {"license", "license.md", "license.txt", "copying", "copying.md", "copying.txt"}
SHELLS = {"sh", "bash", "zsh", "cmd", "cmd.exe", "powershell", "pwsh"}
SHELL_FLAGS = {"-c", "-command", "/c"}
RESERVED_ENV_PREFIXES = ("WINC_", "PLINTH_")
VAR_RE = re.compile(
    r"\$\{(?:file|folder|workspace|input|setting|selection|cursor|env|line|word)(?::[^}]+)?\}"
    r"|\{(?:file|dir|filename|stem|line|project)\}"
)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def matches(pattern, value):
    require(isinstance(value, str) and re.fullmatch(pattern, value, re.ASCII),
            f"invalid value {value!r}")
    return value


def text(value, limit):
    require(isinstance(value, str) and 0 < len(value) <= limit
            and value.strip() == value and value.isprintable(), "invalid display text")
    return value


def read_json(data):
    def unique(pairs):
        obj = dict(pairs)
        require(len(obj) == len(pairs), "duplicate JSON key")
        return obj
    return json.loads(data, object_pairs_hook=unique)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def inspect(data):
    require(len(data) <= 2 * MAX, "archive too large")
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        files = archive.infolist()
        require(0 < len(files) <= 4096 and sum(f.file_size for f in files) <= MAX,
                "package too large")
        seen = set()
        for f in files:
            name = f.filename.removesuffix("/")
            require(not stat.S_ISLNK(f.external_attr >> 16)
                    and f.compress_type in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED)
                    and not f.flag_bits & 1 and name.casefold() not in seen
                    and not any(not s or s.startswith(".") or s.endswith((" ", "."))
                                or "\\" in s or ":" in s for s in name.split("/")),
                    f"unsafe archive entry {name!r}")
            seen.add(name.casefold())
        require(archive.getinfo("plugin.json").file_size <= 256 * 1024, "manifest too large")
        require(archive.testzip() is None, "corrupt ZIP")
        return read_json(archive.read("plugin.json"))


def package_files(folder):
    require(not folder.is_symlink(), "symlink in package")
    for path in sorted(folder.rglob("*")):
        require(not path.is_symlink(), "symlink in package")
        if path.is_file() and path.name != ".DS_Store":
            yield path


def pack(folder):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as archive:
        for path in package_files(folder):
            if path == folder / "listing.json":
                continue
            # Fixed timestamps and stored bytes make release hashes reproducible.
            entry = zipfile.ZipInfo(path.relative_to(folder).as_posix())
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            archive.writestr(entry, path.read_bytes())
    return buf.getvalue()


def download(repo, tag, asset):
    url = f"https://github.com/{repo}/releases/download/{tag}/{asset}"
    return subprocess.check_output(["curl", "-q", "-fsSL", "--proto", "=https",
                                    "--proto-redir", "=https", "--max-time", "60",
                                    "--max-filesize", str(2 * MAX), "--", url])


def theme_preview(data, manifest):
    # Only copy plain colors. Never embed code, CSS, or remote resources.
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        for path in manifest["contributes"]["themes"]:
            if not isinstance(path, str) or path not in archive.namelist():
                continue
            if archive.getinfo(path).file_size > 256 * 1024:
                continue
            try:
                source = archive.read(path)
                if Path(path).suffix == ".toml":
                    theme = tomllib.loads(source.decode("utf-8"))
                    palette = theme.get("palette")
                    if theme.get("color_scheme") == "auto":
                        dark = theme.get("dark")
                        palette = dark.get("palette") if isinstance(dark, dict) else None
                    colors = dict(palette, textMuted=palette.get("text_muted")) if isinstance(palette, dict) else None
                else:
                    theme = read_json(source)
                    colors = theme.get("colors") if isinstance(theme, dict) else None
            except (ValueError, RecursionError):
                continue
            keys = ("frame", "card", "text", "textMuted", "accent", "selection")
            if isinstance(colors, dict) and all(isinstance(colors.get(k), str)
                                               and re.fullmatch(r"#[0-9A-Fa-f]{6}", colors[k])
                                               for k in keys):
                return {k: colors[k] for k in keys}
    return None


def download_published(repo, tag, asset, attempts=4, delay=2.0):
    for attempt in range(1, attempts + 1):
        try:
            return download(repo, tag, asset)
        except subprocess.CalledProcessError:
            if attempt == attempts:
                raise
            time.sleep(delay * attempt)


def check_docs(data, groups):
    # Standalone language packs have a strict 3-file allowlist without README/LICENSE.
    if groups == ["languages"]:
        return
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        root_files = {
            f.filename.casefold()
            for f in archive.infolist()
            if "/" not in f.filename and f.file_size > 0
        }
    require(bool(root_files & README_NAMES) and bool(root_files & LICENSE_NAMES),
            "missing README or LICENSE")


def check_security(manifest):
    contributes = manifest.get("contributes", {})
    for field in ("commands", "formatters", "fixers", "languageServers"):
        items = contributes.get(field)
        if not isinstance(items, list):
            continue
        for item in items:
            if not isinstance(item, dict):
                continue
            env = item.get("env")
            if isinstance(env, dict):
                groups = [env, *(v for v in env.values() if isinstance(v, dict))]
                reserved = sorted({
                    k for group in groups for k in group
                    if isinstance(k, str) and k.startswith(RESERVED_ENV_PREFIXES)
                })
                require(not reserved, f"reserved host environment variable {reserved}")
            command = item.get("command")
            programs = list(command.values()) if isinstance(command, dict) else [command]
            args = item.get("args")
            arg_lists = list(args.values()) if isinstance(args, dict) else [args]
            if item.get("shell") is True:
                texts = [p for p in programs if isinstance(p, str)]
                for values in arg_lists:
                    if isinstance(values, list):
                        texts.extend(v for v in values if isinstance(v, str))
                require(not any(VAR_RE.search(t) for t in texts),
                        "shell command interpolates variables")
            is_shell = any(isinstance(p, str) and Path(p).name.casefold() in SHELLS for p in programs)
            if is_shell:
                for values in arg_lists:
                    if not isinstance(values, list):
                        continue
                    for i, script in enumerate(values):
                        if (i > 0 and isinstance(values[i - 1], str)
                                and values[i - 1].casefold() in SHELL_FLAGS
                                and isinstance(script, str) and VAR_RE.search(script)):
                            raise ValueError("shell command interpolates variables")


def entry(data, source, official):
    manifest = inspect(data)
    key = matches(ID, manifest["id"])
    require(len(key) <= 80 and key.startswith("plinth.") == official, "reserved namespace")
    version = matches(VERSION, manifest["version"])
    require(key == source["id"] and source["version"] == version, "identity mismatch")
    require(source["sha256"] == digest(data), "checksum mismatch")
    groups = sorted({cat for k, cat in CATEGORIES.items() if manifest["contributes"].get(k)})
    require(groups, "no supported contributions")
    permissions = manifest.get("permissions", [])
    require(isinstance(permissions, list)
            and all(isinstance(p, dict) and p.get("kind") == "process" for p in permissions),
            "invalid permissions")
    if "languages" in groups:
        require(not permissions, "language packs cannot request process access")
    check_docs(data, groups)
    check_security(manifest)
    minimum = matches(VERSION + r"(?:-(?:alpha|beta|rc)\.(?:0|[1-9]\d{0,8}))?",
                      source.get("minPlinth", "0.1.0-beta.5"))
    row = dict(id=key, name=text(manifest["name"], 80), version=version,
                official=official, repository=source["repository"], tag=source["tag"],
                asset=source["asset"], sha256=source["sha256"], minPlinth=minimum,
                summary={k: text(source["summary"][k], 240) for k in ("en", "zh")},
                categories=groups, permissions=permissions)
    if "themes" in groups and (preview := theme_preview(data, manifest)):
        row["themePreview"] = preview
    return row


def community(path):
    meta = read_json(path.read_bytes())
    require(path.stem == meta["id"], "filename must match id")
    repo = matches(SEGMENT + "/" + SEGMENT, meta["repository"])
    require(repo.casefold() != REPO.casefold(), "reserved repository")
    tag = matches(SEGMENT, meta["tag"])
    asset = matches(SEGMENT + r"\.zip", meta["asset"])
    matches("[a-f0-9]{64}", meta["sha256"])
    return entry(download(repo, tag, asset), meta, False)


def build():
    rows = []
    Path("dist").mkdir(exist_ok=True)
    for folder in sorted(Path("official").iterdir()):
        if folder.name == ".DS_Store" and folder.is_file() and not folder.is_symlink():
            continue
        require(folder.is_dir() and not folder.is_symlink(), "expected official folder")
        data = pack(folder)
        m = inspect(data)
        key, version = m["id"], m["version"]
        tag = f"{key}-v{version}"
        asset = tag + ".zip"
        listing = read_json((folder / "listing.json").read_bytes())
        row = entry(data, dict(id=key, version=version, repository=REPO,
                               tag=tag, asset=asset, sha256=digest(data), summary=listing,
                               minPlinth=listing.get("minPlinth", "0.1.0-beta.5")), True)
        (Path("dist") / asset).write_bytes(data)
        rows.append(row)
    rows.extend(community(p) for p in sorted(Path("registry").glob("*.json")))
    validate(rows)
    return rows


def validate(rows):
    require(len(rows) <= 1000 and len({r["id"] for r in rows}) == len(rows), "duplicate or excessive IDs")
    if not Path("index.json").exists():
        return
    old = {r["id"]: r for r in read_json(Path("index.json").read_bytes())["extensions"]}
    for row in rows:
        prev = old.get(row["id"])
        if prev:
            require(prev["repository"] == row["repository"], "publisher changed")
            require(list(map(int, prev["version"].split("."))) <= list(map(int, row["version"].split("."))),
                    "version rollback")
            if prev["version"] == row["version"]:
                require(prev["sha256"] == row["sha256"], "increment the version for changed bytes")


def publish(row):
    tag, asset = row["tag"], row["asset"]
    if subprocess.run(["gh", "release", "view", tag], stdout=subprocess.DEVNULL).returncode:
        subprocess.run(["gh", "release", "create", tag, f"dist/{asset}", "--target", "main",
                        "--title", f'{row["name"]} {row["version"]}', "--notes", row["summary"]["en"]
                        + "\n\n" + row["summary"]["zh"] + "\n\nSHA-256 \x60" + row["sha256"] + "\x60"],
                       check=True)
    require(digest(download_published(REPO, tag, asset)) == row["sha256"], "published ZIP mismatch")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--publish", action="store_true", help="maintainers on main only")
    args = parser.parse_args()
    extensions = build()
    index = json.dumps(dict(schema=1, extensions=extensions), indent=2, ensure_ascii=False) + "\n"
    require(len(index.encode()) <= 2 * 1024 * 1024, "catalog too large")
    if args.publish:
        for item in extensions:
            if item["official"]:
                publish(item)
    Path("dist/index.json").write_text(index, encoding="utf-8")
    print(f"{len(extensions)} extensions")
