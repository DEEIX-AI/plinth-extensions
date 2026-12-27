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
    "themes": "themes",
    "styleOverlays": "themes",
    "iconThemes": "icons",
    "localizations": "languages",
}
ID = r"[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+"
SEGMENT = r"[A-Za-z0-9_][A-Za-z0-9_.-]{0,126}"
VERSION = r"(?:0|[1-9]\d{0,8})(?:\.(?:0|[1-9]\d{0,8})){2}"
PACK_VERSION = VERSION + r"(?:\+rev\.[1-9]\d{0,8})?"
LEGACY_LANGUAGES = {"plinth.locale-" + tag for tag in ("de-de", "fr-fr", "ja-jp", "ko-kr")}
README_NAMES = {"readme", "readme.md", "readme.txt"}
LICENSE_NAMES = {"license", "license.md", "license.txt", "copying", "copying.md", "copying.txt"}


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


def check_resource_policy(manifest):
    contributes = manifest.get("contributes")
    require(isinstance(contributes, dict), "contributes must be an object")
    unsupported = sorted(k for k in contributes if k not in CATEGORIES)
    require(not unsupported, f"unsupported contributions: {', '.join(unsupported)}")
    if "localizations" in contributes:
        locs = contributes["localizations"]
        require(isinstance(locs, list) and len(locs) == 1 and len(contributes) == 1,
                "language packs must contain a single localizations contribution")
    permissions = manifest.get("permissions", [])
    require(isinstance(permissions, list) and not permissions,
            "resource extensions cannot request permissions")
    return permissions


def pack_version(version):
    base, _, revision = matches(PACK_VERSION, version).partition("+rev.")
    return (*map(int, base.split(".")), int(revision or 0))


def language_tag(key, version):
    # Keep the old <id>-v0.3.x tags immutable, even when Plinth reaches 0.3.x.
    return f"{key}-plinth-v{version.replace('+rev.', '-r')}"


def official_language(row):
    return row["official"] and row["categories"] == ["languages"]


def entry(data, source, official):
    manifest = inspect(data)
    key = matches(ID, manifest["id"])
    require(len(key) <= 80 and key.startswith("plinth.") == official, "reserved namespace")
    permissions = check_resource_policy(manifest)
    language = official and "localizations" in manifest["contributes"]
    version = matches(PACK_VERSION if language else VERSION, manifest["version"])
    require(key == source["id"] and source["version"] == version, "identity mismatch")
    require(source["sha256"] == digest(data), "checksum mismatch")
    groups = sorted({cat for k, cat in CATEGORIES.items() if manifest["contributes"].get(k)})
    require(groups, "no supported contributions")
    check_docs(data, groups)
    if official and groups == ["languages"]:
        require("minPlinth" in source, f"{key}: official language packs must specify minPlinth")
    minimum = matches(VERSION + r"(?:-(?:alpha|beta|rc)\.(?:0|[1-9]\d{0,8}))?",
                      source.get("minPlinth", "0.1.0-beta.5"))
    if language:
        require(key.startswith("plinth.locale-") and "winc" not in manifest,
                f"{key}: expected a current official language manifest")
        require(minimum == version.split("+")[0] and pack_version(version) >= (0, 1, 3, 0),
                f"{key}: package version must match the target Plinth release")
    row = dict(id=key, name=text(manifest["name"], 80), version=version,
                official=official, repository=source["repository"], tag=source["tag"],
                asset=source["asset"], sha256=source["sha256"], minPlinth=minimum,
                summary={k: text(source["summary"][k], 240) for k in ("en", "zh")},
                categories=groups, permissions=permissions)
    if "themes" in groups and manifest["contributes"].get("themes") and (preview := theme_preview(data, manifest)):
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
        check_resource_policy(m)
        tag = (language_tag(key, version) if "localizations" in m["contributes"]
               else f"{key}-v{version}")
        asset = tag + ".zip"
        listing = read_json((folder / "listing.json").read_bytes())
        source = dict(id=key, version=version, repository=REPO,
                      tag=tag, asset=asset, sha256=digest(data), summary=listing)
        if "minPlinth" in listing:
            source["minPlinth"] = listing["minPlinth"]
        row = entry(data, source, True)
        (Path("dist") / asset).write_bytes(data)
        rows.append(row)
    rows.extend(community(p) for p in sorted(Path("registry").glob("*.json")))
    validate(rows)
    packs = [r for r in rows if official_language(r)]
    if packs:
        baseline = read_json(Path("translations/baseline.json").read_bytes())
        require(all(r["minPlinth"] == baseline["plinth"] for r in packs),
                "official language packs must match translations/baseline.json")
    return rows


def validate(rows):
    require(len(rows) <= 1000 and len({r["id"] for r in rows}) == len(rows), "duplicate or excessive IDs")
    language_releases = {(r["version"], r["minPlinth"]) for r in rows
                         if official_language(r)}
    require(len(language_releases) <= 1, "official language packs must share version and minPlinth")
    old = published_rows()
    for row in rows:
        prev = old.get(row["id"])
        if prev:
            require(prev["repository"] == row["repository"], "publisher changed")
            # Only the first switch from the four independently numbered packs may go backwards.
            legacy = (official_language(row) and row["id"] in LEGACY_LANGUAGES
                      and official_language(prev) and "languageHistory" not in prev
                      and prev["version"] in {"0.3.0", "0.3.1", "0.3.2"}
                      and prev["tag"] == f'{row["id"]}-v{prev["version"]}')
            require(legacy or pack_version(prev["version"]) <= pack_version(row["version"]),
                    "version rollback")
            if prev["version"] == row["version"]:
                require(prev["sha256"] == row["sha256"], "increment the version for changed bytes")
        if official_language(row):
            history = []
            if prev and "languageHistory" in prev:
                history = list(prev["languageHistory"])
                if row["minPlinth"] != prev["minPlinth"]:
                    history.append({k: prev[k] for k in ("version", "sha256")})
            row["languageHistory"] = history


def published_rows():
    path = Path("index.json")
    if not path.exists():
        return {}
    return {r["id"]: r for r in read_json(path.read_bytes())["extensions"]}


def publication(rows, release_tag):
    # A regular merge must neither publish staged translations nor remove the
    # last verified language builds from the public catalog.
    previous = [r for r in published_rows().values() if official_language(r)]
    if not release_tag:
        return [r for r in rows if not official_language(r)] + previous
    packs = [r for r in rows if official_language(r)]
    require(packs and all("v" + r["minPlinth"] == release_tag for r in packs),
            "official language pack target does not match the released tag")
    require({r["id"] for r in previous} <= {r["id"] for r in packs},
            "missing a published official language pack")
    return rows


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
    parser.add_argument("--release-tag", help="verified stable Plinth release for official languages")
    args = parser.parse_args()
    extensions = build()
    if args.publish or args.release_tag:
        extensions = publication(extensions, args.release_tag)
    require(len(extensions) <= 1000 and len({r["id"] for r in extensions}) == len(extensions),
            "duplicate or excessive IDs")
    index = json.dumps(dict(schema=1, extensions=extensions), indent=2, ensure_ascii=False) + "\n"
    require(len(index.encode()) <= 2 * 1024 * 1024, "catalog too large")
    if args.publish:
        for item in extensions:
            if item["official"] and (args.release_tag or not official_language(item)):
                publish(item)
    Path("dist/index.json").write_text(index, encoding="utf-8")
    print(f"{len(extensions)} extensions")
