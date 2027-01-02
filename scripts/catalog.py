"""Build the official release index without importing or executing extension code."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import re
import stat
import subprocess
from tempfile import TemporaryDirectory
import time
import tomllib
import zipfile

from assets import check_assets

DEVICE = re.compile(r"(?:con|prn|aux|nul|(?:com|lpt)[1-9¹²³])", re.IGNORECASE)
REPO = "DEEIX-AI/plinth-extensions"
MAX = 20 * 1024 * 1024
CATEGORIES = {
    "themes": "themes",
    "styleOverlays": "themes",
    "iconThemes": "icons",
    "localizations": "languages",
    "templates": "templates",
    "panels": "templates",
}
ID = r"[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+"
LOCALE = re.compile(r"[a-z]{2,3}(?:-[a-z]{4})?(?:-[a-z]{2}|-[0-9]{3})?"
                    r"((?:-[a-z0-9]{5,8}|-[0-9][a-z0-9]{3})*)")
LABEL_KEY = r"[A-Za-z][A-Za-z0-9._-]*"
VERSION = r"(?:0|[1-9]\d{0,8})(?:\.(?:0|[1-9]\d{0,8})){2}"
MINIMUM = VERSION + r"(?:-(?:alpha|beta|rc)\.(?:0|[1-9]\d{0,8}))?"
PACK_VERSION = VERSION + r"(?:\+rev\.[1-9]\d{0,8})?"
# Explicit release inventory. A new folder alone cannot opt a package into publication.
OFFICIAL_LOCALES = ("de-DE", "es-ES", "fr-FR", "hi-IN", "it-IT", "ja-JP",
                    "ko-KR", "nl-NL", "pl-PL", "pt-BR", "sv-SE", "zh-TW")
OFFICIAL_RESOURCES = {"book": "themes", "callouts": "templates"}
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

    def invalid(token):
        raise ValueError(f"invalid JSON number {token}")

    return json.loads(data, object_pairs_hook=unique, parse_constant=invalid)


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
                    and name.isprintable() and not re.search(r'[\\:<>"|?*]', name)
                    and not any(not s or s.startswith(".") or s.endswith((" ", "."))
                                or DEVICE.fullmatch(s.split(".")[0]) for s in name.split("/")),
                    f"unsafe archive entry {name!r}")
            parts = name.casefold().split("/")
            require(not {"examples", "testdata"}.intersection(parts)
                    and (len(parts) == 1 or parts[-1] != "plugin.json")
                    and not name.casefold().endswith(".zip"),
                    f"unexpected example, test fixture or embedded package: {name}")
            seen.add(name.casefold())
        require(archive.getinfo("plugin.json").file_size <= 256 * 1024, "manifest too large")
        require(archive.testzip() is None, "corrupt ZIP")
        return read_json(archive.read("plugin.json").decode("utf-8"))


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


def example_id(key):
    local = key.removeprefix("plinth.")
    return local.startswith("example.")


# Built-in panel icons from the pinned Plinth manifest schema.
PANEL_GROUP_ICONS = frozenset("""
align-left bookmark box braces calendar check-circle clipboard code compose-new database
file-code file-plus file-spreadsheet file-text files folder git-branch globe hash heading-1
highlighter history image info link list list-ordered list-tree markdown notebook package
palette paperclip pencil pin plus puzzle quote search sigma sliders square-check table teacup
terminal workflow
""".split())


def check_panel_actions(panel, ids, check_title):
    def validate(actions):
        require(isinstance(actions, list) and 1 <= len(actions) <= len(ids)
                and all(isinstance(a, str) and a in ids for a in actions)
                and len(set(actions)) == len(actions), "expected distinct local template IDs in actions")

    if "actions" in panel or "groups" not in panel:
        validate(panel.get("actions"))
    if "groups" not in panel:
        return
    groups = panel["groups"]
    require(isinstance(groups, list) and 1 <= len(groups) <= 32, "expected 1 to 32 panel groups")
    grouped = set()
    for group in groups:
        require(isinstance(group, dict) and {"title", "actions"} <= group.keys()
                <= {"title", "actions", "icon"}, "invalid panel group fields")
        check_title(group["title"])
        if "icon" in group:
            require(isinstance(group["icon"], str) and group["icon"] in PANEL_GROUP_ICONS,
                    "invalid panel group icon")
        validate(group["actions"])
        require(grouped.isdisjoint(group["actions"]), "template appears in multiple groups")
        grouped.update(group["actions"])


def check_templates(data, manifest):
    """Check both the declared commands and the Markdown bytes in the actual package."""
    items = manifest["contributes"]
    if "templates" not in items and "panels" not in items:
        return manifest["name"]
    templates = items.get("templates")
    require(isinstance(templates, list) and 1 <= len(templates) <= 256, "expected 1–256 templates")
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        locales = [f for f in archive.infolist() if re.fullmatch(r"locales/[^/]+\.json", f.filename)]
        require(len(locales) <= 32, "too many locale files")
        tables = {}
        for info in locales:
            tag = Path(info.filename).stem.lower()
            locale = LOCALE.fullmatch(tag)
            require(locale, f"invalid locale tag {tag}")
            variants = locale[1].split("-")
            require(len(set(variants)) == len(variants), "duplicate locale variant")
            require(info.file_size <= 65536, f"{info.filename} exceeds 64 KiB")
            table = read_json(archive.read(info).decode("utf-8"))
            require(isinstance(table, dict) and all(re.fullmatch(LABEL_KEY, k) and isinstance(v, str)
                                                  for k, v in table.items()),
                    f"invalid locale file {info.filename}")
            tables[tag] = table
        ordered = [tables[t] for t in sorted(tables, key=lambda t: (t != "en-us", t != "en", t))]

        def label(value, limit=80, required=True):
            require(isinstance(value, str), "expected plain text")
            ref = re.fullmatch(f"%({LABEL_KEY})%", value)
            values = [t[ref[1]] for t in ordered if ref[1] in t] if ref else [value]
            require(values, f"missing translation for {value!r}")
            for v in [value, *values]:
                require(len(v) <= limit and (not required or v.strip()) and
                        not re.search(r"[\x00-\x1f\x7f-\x9f\u2028-\u202e\u2066-\u2069\ud800-\udfff]", v),
                        f"invalid label {v!r} (one line, at most {limit} characters)")
            return values[0]

        name = text(label(manifest["name"]), 80)
        names = set(archive.namelist())
        ids, checked = set(), set()
        for item in templates:
            require(isinstance(item, dict) and item.keys() == {"id", "title", "path"},
                    "expected only id, title and path in a template")
            key = matches("[a-z0-9_-]+", item["id"])
            require(key not in ids, f"duplicate template {key!r}")
            ids.add(key)
            label(item["title"])
            path = item["path"]
            require(isinstance(path, str) and path in names and Path(path).suffix.lower() in (".md", ".markdown"),
                    f"missing or invalid Markdown template {path!r}")
            if path not in checked:
                require(archive.getinfo(path).file_size <= 1024 * 1024, f"{path} exceeds 1 MiB")
                body = archive.read(path).decode("utf-8").lstrip("\ufeff")
                require("\0" not in body, f"NUL in {path}")
                require(re.sub(r"\{\{\s*cursor\s*\}\}", "", body).strip(), f"empty template {path}")
                checked.add(path)

        if "panels" in items:
            panels = items["panels"]
            require(isinstance(panels, list) and len(panels) == 1, "expected exactly one panel")
            panel = panels[0]
            require(isinstance(panel, dict) and {"id", "title"} <= panel.keys()
                    <= {"id", "title", "actions", "groups", "description"}, "invalid panel fields")
            matches("[a-z0-9_-]+", panel["id"])
            label(panel["title"])
            label(panel.get("description", ""), 240, required=False)
            check_panel_actions(panel, ids, label)
        return name


def toml_themes(manifest):
    return [path for path in manifest["contributes"].get("themes", [])
            if isinstance(path, str) and Path(path).suffix == ".toml"]


def read_theme_toml(source, label):
    try:
        theme = tomllib.loads(source.decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise ValueError(f"{label}: invalid TOML ({error})") from error

    schema_version = theme.get("schema_version")
    require(type(schema_version) is int and schema_version == 2,
            f"{label}: schema_version must be integer 2")
    return theme


def check_minimum(value, groups, *, ui_icons=False, native_theme=False):
    matches(MINIMUM, value)
    if ui_icons or native_theme or "templates" in groups:
        require(pack_version(value.split("-")[0])[:3] >= (0, 1, 5),
                "minPlinth must be 0.1.5 or later for TOML themes, templates or interface icons")
    return value


def check_resource_policy(manifest):
    require(isinstance(manifest, dict) and manifest.keys() <= {
        "$schema", "id", "name", "version", "description", "platforms", "permissions", "winc", "contributes"
    }, "unsupported manifest field")
    if "platforms" in manifest:
        platforms = manifest["platforms"]
        require(isinstance(platforms, list) and platforms
                and all(p in ("macos", "linux", "windows") for p in platforms)
                and len(platforms) == len(set(platforms)), "invalid platforms")
    contributes = manifest.get("contributes")
    require(isinstance(contributes, dict), "contributes must be an object")
    require(all(isinstance(v, list) for v in contributes.values()), "expected contribution arrays")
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


def entry(data, listing):
    manifest = inspect(data)
    key = matches(ID, manifest["id"])
    require(len(key) <= 80 and key.startswith("plinth."), "expected an official plinth.* ID")
    require(not example_id(key), "example packages cannot be published")
    permissions = check_resource_policy(manifest)
    display_name = check_templates(data, manifest)
    language = "localizations" in manifest["contributes"]
    version = matches(PACK_VERSION if language else VERSION, manifest["version"])
    groups = sorted({cat for k, cat in CATEGORIES.items() if manifest["contributes"].get(k)})
    require(groups, "no supported contributions")
    check_docs(data, groups)
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        ui_icons = check_assets(archive, manifest["contributes"])
        themes = toml_themes(manifest)
        for path in themes:
            name = path.removeprefix("./")
            require(name in archive.namelist(), f"missing theme file: {name}")
            read_theme_toml(archive.read(name), name)
    if language:
        require("minPlinth" in listing, f"{key}: official language packs must specify minPlinth")
    minimum = check_minimum(listing.get("minPlinth", "0.1.0-beta.5"), groups,
                            ui_icons=ui_icons, native_theme=bool(themes))
    if language:
        require(key.startswith("plinth.locale-") and "winc" not in manifest,
                f"{key}: expected a current official language manifest")
        require(minimum == version.split("+")[0] and pack_version(version) >= (0, 1, 3, 0),
                f"{key}: package version must match the target Plinth release")
    tag = language_tag(key, version) if language else f"{key}-v{version}"
    row = dict(id=key, name=text(display_name, 80), version=version,
                official=True, repository=REPO, tag=tag, asset=tag + ".zip",
                sha256=digest(data), minPlinth=minimum,
                summary={k: text(listing[k], 240) for k in ("en", "zh")},
                categories=groups, permissions=permissions)
    if "platforms" in manifest:
        row["platforms"] = manifest["platforms"]
    if "themes" in groups and manifest["contributes"].get("themes") and (preview := theme_preview(data, manifest)):
        row["themePreview"] = preview
    return row


def check_language_folder(folder):
    paths = {f.relative_to(folder).as_posix() for f in package_files(folder)}
    require(paths == {"plugin.json", "listing.json", "ui/main.ftl"}, f"{folder.name}: unexpected files")
    tag = folder.name.removeprefix("language-")
    manifest = read_json((folder / "plugin.json").read_bytes())
    require(manifest["id"] == "plinth.locale-" + tag.lower()
            and not manifest.get("permissions") and manifest["contributes"] == {
                "localizations": [{"locale": tag, "name": manifest["name"], "dir": "ui"}]},
            f"{folder.name}: invalid language pack identity or contribution")


def approved_language_ids():
    return {"plinth.locale-" + locale.lower() for locale in OFFICIAL_LOCALES}


def build():
    require(all(p.name in {"README.md", ".DS_Store"} and p.is_file() and not p.is_symlink()
                for p in Path("registry").glob("*")),
            "submit community registrations to DEEIX-AI/plinth-registry")
    rows = []
    require(not Path("official").is_symlink(), "official must be a local directory")
    dist = Path("dist")
    require(not dist.is_symlink(), "dist must be a local directory")
    dist.mkdir(exist_ok=True)
    for path in dist.iterdir():
        require(path.is_file() and not path.is_symlink(), f"unexpected directory or link: {path}")
    folders = {p.name: p for p in Path("official").iterdir()
               if not (p.name == ".DS_Store" and p.is_file() and not p.is_symlink())}
    expected = {"language-" + tag for tag in OFFICIAL_LOCALES}
    expected.update(OFFICIAL_RESOURCES)
    require(folders.keys() == expected,
            f"official release inventory mismatch: {sorted(folders.keys() ^ expected)}")
    for folder in sorted(folders.values()):
        require(folder.is_dir() and not folder.is_symlink(), "expected official folder")
        if folder.name not in OFFICIAL_RESOURCES:
            check_language_folder(folder)
        data = pack(folder)
        row = entry(data, read_json((folder / "listing.json").read_bytes()))
        if folder.name in OFFICIAL_RESOURCES:
            require(row["id"] == "plinth." + folder.name and approved_resource(row),
                    f"{folder.name}: unexpected official resource identity or category")
        (dist / row["asset"]).write_bytes(data)
        rows.append(row)
    # Release assets come only from official packages. Leave stale files untouched for inspection.
    allowed = {"index.json", ".DS_Store"} | {r["asset"] for r in rows}
    for path in dist.iterdir():
        require(path.name in allowed, f"unlisted file {path}: use a clean dist directory")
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
    require(all(r["official"] for r in old.values()), "migrate existing community listings before publishing")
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


def approved_resource(row):
    key = row["id"]
    category = OFFICIAL_RESOURCES.get(key.removeprefix("plinth."))
    return (row["official"] and key.startswith("plinth.") and category is not None
            and row["categories"] == [category])


def approved(row):
    if official_language(row):
        return row["id"] in approved_language_ids()
    return approved_resource(row)


def publication(rows, release_tag):
    # A regular merge keeps the entire last verified index, including resources.
    previous = list(published_rows().values())
    require(all(approved(r) for r in previous), "unapproved language or resource in the public catalog")
    if not release_tag:
        return previous
    packs = [r for r in rows if official_language(r)]
    require(packs and all("v" + r["minPlinth"] == release_tag for r in packs),
            "official language pack target does not match the released tag")
    eligible = [r for r in rows if approved(r) and (official_language(r)
                or pack_version(r["minPlinth"]) <= pack_version(release_tag[1:]))]
    require({r["id"] for r in previous} <= {r["id"] for r in eligible},
            "missing a published official package")
    return eligible


def check_release(row, release_tag, xtask):
    path = Path("dist") / row["asset"]

    def check(source):
        result = read_json(subprocess.check_output([xtask, "plugin", "check", str(source)]))
        require(result["id"] == row["id"] and result["version"] == row["version"]
                and result["compatible"] and result["canActivate"],
                f"{path}: cannot activate on {release_tag}: {result.get('resourceIssue')}")

    if pack_version(release_tag[1:])[:3] >= (0, 1, 5):
        check(path)
    else:
        # Earlier desktop checkers only accept directories. Use the verified package contents.
        data = path.read_bytes()
        inspect(data)
        with TemporaryDirectory() as folder, zipfile.ZipFile(io.BytesIO(data)) as archive:
            archive.extractall(folder)
            check(folder)


def publish(row):
    tag, asset = row["tag"], row["asset"]
    path = Path("dist") / asset
    require(approved(row)
            and asset == tag + ".zip" and path.name == asset
            and not path.is_symlink() and digest(path.read_bytes()) == row["sha256"],
            "unverified official ZIP")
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
    parser.add_argument("--check-with", help="validate release packages with the matching desktop xtask")
    args = parser.parse_args()
    if args.check_with and not args.release_tag:
        parser.error("--check-with requires --release-tag")
    extensions = build()
    if args.publish or args.release_tag:
        extensions = publication(extensions, args.release_tag)
    require(len(extensions) <= 1000 and len({r["id"] for r in extensions}) == len(extensions),
            "duplicate or excessive IDs")
    index = json.dumps(dict(schema=1, extensions=extensions), indent=2, ensure_ascii=False) + "\n"
    require(len(index.encode()) <= 2 * 1024 * 1024, "catalog too large")
    if args.check_with:
        for item in extensions:
            check_release(item, args.release_tag, args.check_with)
    if args.publish and args.release_tag:
        for item in extensions:
            publish(item)
    Path("dist/index.json").write_text(index, encoding="utf-8")
    print(f"{len(extensions)} extensions")
