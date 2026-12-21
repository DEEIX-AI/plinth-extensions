"""Validate and pack a local Plinth extension or theme folder without Rust/Cargo."""
import argparse
import io
import json
from pathlib import Path
import re
import sys
import tomllib
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
import catalog  # noqa: E402

THEME_ID_RE = re.compile(r"^[a-z0-9][a-z0-9-]*(?:\.[a-z0-9][a-z0-9-]*)+$")
HEX_OR_RGBA_RE = re.compile(
    r"^(?:#(?:[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})|rgba\(\s*\d{1,3}\s*,\s*\d{1,3}\s*,\s*\d{1,3}\s*,\s*(?:0|1|0?\.\d+)\s*\))$"
)
REQUIRED_PALETTE_KEYS = ("frame", "card", "text", "text_muted", "accent")


def _check_palette(palette, where):
    catalog.require(isinstance(palette, dict), f"{where}: expected table")
    for key in REQUIRED_PALETTE_KEYS:
        val = palette.get(key)
        catalog.require(
            isinstance(val, str) and bool(HEX_OR_RGBA_RE.fullmatch(val.strip())),
            f"{where}.{key}: expected #RRGGBB, #RRGGBBAA, or rgba(...), got {val!r}",
        )


def check_theme_toml(source: bytes, label: str, expected_id: str | None = None):
    """Validate core theme.toml v1 rules (pure stdlib tomllib)."""
    try:
        theme = tomllib.loads(source.decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise ValueError(f"{label}: invalid TOML ({error})") from error

    schema_version = theme.get("schema_version")
    catalog.require(type(schema_version) is int and schema_version == 1,
                    f"{label}: schema_version must be integer 1")
    tid = theme.get("id")
    catalog.require(isinstance(tid, str) and len(tid) <= 64 and bool(THEME_ID_RE.fullmatch(tid)),
                    f"{label}: invalid theme id {tid!r}")
    if expected_id is not None:
        catalog.require(tid == expected_id,
                        f"{label}: id {tid!r} must match folder name {expected_id!r}")
    catalog.require(isinstance(theme.get("name"), str) and bool(theme["name"].strip()),
                    f"{label}: missing name")
    version = theme.get("version")
    catalog.require(isinstance(version, str) and bool(re.fullmatch(catalog.VERSION, version, re.ASCII)),
                    f"{label}: invalid SemVer version {version!r}")

    scheme = theme.get("color_scheme")
    catalog.require(scheme in ("light", "dark", "auto"),
                    f"{label}: color_scheme must be 'light', 'dark', or 'auto' (got {scheme!r})")
    if scheme == "auto":
        catalog.require("palette" not in theme,
                        f"{label}: color_scheme='auto' must not define top-level [palette]; use [light.palette] and [dark.palette]")
        light = theme.get("light")
        dark = theme.get("dark")
        catalog.require(isinstance(light, dict) and isinstance(dark, dict),
                        f"{label}: color_scheme='auto' requires [light.palette] and [dark.palette]")
        _check_palette(light.get("palette"), f"{label}: light.palette")
        _check_palette(dark.get("palette"), f"{label}: dark.palette")
    else:
        _check_palette(theme.get("palette"), f"{label}: palette")

    typo = theme.get("typography")
    if isinstance(typo, dict) and "paragraph_gap" in typo:
        gap = typo["paragraph_gap"]
        catalog.require(
            isinstance(gap, (int, float)) and not isinstance(gap, bool) and 0.3 <= gap <= 2.5,
            f"{label}: typography.paragraph_gap must be between 0.3 and 2.5 em (got {gap!r})",
        )
    return theme


def _norm_ref(path: str) -> str:
    return path.removeprefix("./").strip("/")


def check_extension(folder: Path):
    """Validate an extension folder containing plugin.json. Returns (manifest, groups, zip_bytes)."""
    data = catalog.pack(folder)
    manifest = catalog.inspect(data)
    key = catalog.matches(catalog.ID, manifest["id"])
    catalog.require(len(key) <= 80, f"extension id exceeds 80 characters: {key!r}")
    catalog.text(manifest["name"], 80)
    catalog.matches(catalog.VERSION, manifest["version"])
    contributes = manifest.get("contributes")
    catalog.require(isinstance(contributes, dict), "contributes must be an object")
    groups = sorted({cat for k, cat in catalog.CATEGORIES.items() if contributes.get(k)})
    catalog.require(groups, "no supported contributions")
    permissions = manifest.get("permissions", [])
    catalog.require(isinstance(permissions, list)
                    and all(isinstance(p, dict) and p.get("kind") == "process" for p in permissions),
                    "invalid permissions")
    if "languages" in groups:
        catalog.require(not permissions, "language packs cannot request process access")
    catalog.check_docs(data, groups)
    catalog.check_security(manifest)

    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        names = set(archive.namelist())
        for theme_path in contributes.get("themes", []):
            catalog.require(isinstance(theme_path, str), "theme path must be a string")
            norm = _norm_ref(theme_path)
            catalog.require(norm in names, f"missing theme file: {theme_path}")
            if Path(norm).suffix == ".toml":
                check_theme_toml(archive.read(norm), norm)
        for item in contributes.get("iconThemes", []):
            norm = _norm_ref(item["path"])
            catalog.require(norm in names, f"missing iconTheme file: {item['path']}")
        for item in contributes.get("snippets", []):
            norm = _norm_ref(item["path"])
            catalog.require(norm in names, f"missing snippet file: {item['path']}")
        for item in contributes.get("buttons", []):
            if "icon" in item and isinstance(item["icon"], str) and not item["icon"].startswith("winc:"):
                norm = _norm_ref(item["icon"])
                catalog.require(norm in names, f"missing button icon: {item['icon']}")
        for item in contributes.get("localizations", []):
            prefix = _norm_ref(item["dir"]) + "/"
            has_ftl = any(n.startswith(prefix) and n.endswith(".ftl") for n in names)
            catalog.require(has_ftl, f"localization dir {item['dir']!r} contains no .ftl files")

    return manifest, groups, data


def check_folder(folder: Path, pack_out: Path | None = None):
    folder = folder.resolve()
    catalog.require(folder.is_dir() and not folder.is_symlink(), f"not a directory: {folder}")
    if (folder / "plugin.json").is_file():
        manifest, groups, data = check_extension(folder)
        sha = catalog.digest(data)
        print(f"OK extension {manifest['id']} v{manifest['version']} [{', '.join(groups)}] ({len(data)} bytes)")
        if pack_out is not None:
            pack_out = pack_out.resolve()
            pack_out.parent.mkdir(parents=True, exist_ok=True)
            pack_out.write_bytes(data)
            print(f"Packed: {pack_out}")
            print(f"SHA-256: {sha}")
            if not manifest["id"].startswith("plinth."):
                snippet = {
                    "id": manifest["id"],
                    "version": manifest["version"],
                    "repository": "OWNER/REPO",
                    "tag": f"v{manifest['version']}",
                    "asset": pack_out.name,
                    "sha256": sha,
                    "minPlinth": "0.1.0-beta.5",
                    "summary": {
                        "en": "Short English description.",
                        "zh": "简短中文说明。",
                    },
                }
                print("\nregistry/" + manifest["id"] + ".json template:")
                print(json.dumps(snippet, indent=2, ensure_ascii=False))
        return
    if (folder / "theme.toml").is_file():
        catalog.require(pack_out is None,
                        "standalone theme folder has no plugin.json; add plugin.json, README.md, and LICENSE before --pack")
        for path in folder.rglob("*"):
            catalog.require(not path.is_symlink(), "symlink in theme folder")
        theme = check_theme_toml((folder / "theme.toml").read_bytes(), "theme.toml", expected_id=folder.name)
        print(f"OK standalone theme {theme['id']} v{theme['version']} ({theme['color_scheme']})")
        return
    raise ValueError(f"{folder}: expected plugin.json (extension) or theme.toml (standalone theme)")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path, help="extension or standalone theme directory")
    parser.add_argument("--pack", type=Path, metavar="OUT.zip", help="write a reproducible extension ZIP")
    args = parser.parse_args()
    try:
        check_folder(args.folder, args.pack)
    except (OSError, ValueError, KeyError, TypeError, zipfile.BadZipFile) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
