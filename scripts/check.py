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
from assets import check_assets  # noqa: E402
import catalog  # noqa: E402
from theme_components import check_components  # noqa: E402

THEME_ID_RE = re.compile(r"^[a-z0-9][a-z0-9-]*(?:\.[a-z0-9][a-z0-9-]*)+$")
HEX_OR_RGBA_RE = re.compile(
    r"^(?:#(?:[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})|rgba\(\s*\d{1,3}\s*,\s*\d{1,3}\s*,\s*\d{1,3}\s*,\s*(?:0|1|0?\.\d+)\s*\))$"
)
REQUIRED_PALETTE_KEYS = ("frame", "card", "text", "text_muted", "accent")


def _check_palette(palette, where):
    catalog.require(isinstance(palette, dict), f"{where}: expected table")
    if "backdrop" in palette:
        backdrop = palette["backdrop"]
        catalog.require(isinstance(backdrop, dict) and ("stops" in backdrop or "image" in backdrop),
                        f"{where}.backdrop: expected a table with stops or image")
    for key in REQUIRED_PALETTE_KEYS:
        val = palette.get(key)
        catalog.require(
            isinstance(val, str) and bool(HEX_OR_RGBA_RE.fullmatch(val.strip())),
            f"{where}.{key}: expected #RRGGBB, #RRGGBBAA, or rgba(...), got {val!r}",
        )


def check_theme_toml(source: bytes, label: str, expected_id: str | None = None):
    """Validate core theme.toml V1 and V2 rules (pure stdlib tomllib)."""
    try:
        theme = tomllib.loads(source.decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise ValueError(f"{label}: invalid TOML ({error})") from error

    schema_version = theme.get("schema_version")
    catalog.require(type(schema_version) is int and schema_version in (1, 2),
                    f"{label}: schema_version must be integer 1 or 2")
    check_components(theme, label)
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
    catalog.require(len(key) <= 80 and not catalog.DEVICE.fullmatch(key.split(".")[0]), f"invalid extension id: {key!r}")
    catalog.text(manifest["name"], 80)
    catalog.check_resource_policy(manifest)
    catalog.check_templates(data, manifest)
    official_pack = key.startswith("plinth.locale-") and "localizations" in manifest["contributes"]
    catalog.matches(catalog.PACK_VERSION if official_pack else catalog.VERSION, manifest["version"])
    contributes = manifest["contributes"]
    groups = sorted({cat for k, cat in catalog.CATEGORIES.items() if contributes.get(k)})
    catalog.require(groups, "no supported contributions")
    catalog.check_docs(data, groups)

    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        names = set(archive.namelist())
        for theme_path in contributes.get("themes", []):
            catalog.require(isinstance(theme_path, str), "theme path must be a string")
            norm = _norm_ref(theme_path)
            catalog.require(norm in names, f"missing theme file: {theme_path}")
            if Path(norm).suffix == ".toml":
                check_theme_toml(archive.read(norm), norm)
        for overlay_path in contributes.get("styleOverlays", []):
            catalog.require(isinstance(overlay_path, str), "styleOverlay path must be a string")
            norm = _norm_ref(overlay_path)
            catalog.require(norm in names, f"missing styleOverlay file: {overlay_path}")
        ui_icons = check_assets(archive, contributes)
        for item in contributes.get("localizations", []):
            prefix = _norm_ref(item["dir"]) + "/"
            files = [n for n in names if n.rpartition("/")[0] + "/" == prefix and n.endswith(".ftl")]
            catalog.require(files, f"localization dir {item['dir']!r} contains no .ftl files")
            baseline = Path(__file__).resolve().parents[1] / "translations/baseline.json"
            messages = catalog.read_json(baseline.read_bytes())["messages"]
            # Quick offline preflight only. The registry parses Fluent with the desktop checker.
            keys = (key for name in files for key in re.findall(
                r"(?m)^([A-Za-z][A-Za-z0-9_-]*)[ \t]*=", archive.read(name).decode("utf-8-sig")))
            catalog.require(any(key in messages for key in keys),
                            "no matching Plinth messages in translations/baseline.json")

    return manifest, groups, data, ui_icons


def check_folder(folder: Path, pack_out: Path | None = None, min_plinth: str | None = None):
    catalog.require(not folder.is_symlink(), "symlink in package")
    folder = folder.resolve()
    catalog.require(folder.is_dir() and not folder.is_symlink(), f"not a directory: {folder}")
    if (folder / "plugin.json").is_file():
        manifest, groups, data, ui_icons = check_extension(folder)
        if min_plinth is not None:
            catalog.check_minimum(min_plinth, groups, ui_icons=ui_icons)
        sha = catalog.digest(data)
        print(f"OK extension {manifest['id']} v{manifest['version']} [{', '.join(groups)}] ({len(data)} bytes)")
        if pack_out is not None:
            catalog.require(not pack_out.is_symlink(), "symlink output")
            pack_out = pack_out.resolve()
            catalog.require(not pack_out.is_relative_to(folder), "write the ZIP outside the extension folder")
            pack_out.parent.mkdir(parents=True, exist_ok=True)
            pack_out.write_bytes(data)
            print(f"Packed: {pack_out}")
            print(f"SHA-256: {sha}")
            key = manifest["id"]
            if catalog.example_id(key):
                print("Local example only. Choose your own ID and content before submission.")
                return
            if (ui_icons or "templates" in groups) and not min_plinth:
                print("Local package only. For registration pass --min-plinth with a tested release (0.1.5 or later).")
                return
            if not key.startswith("plinth."):
                snippet = {
                    "id": manifest["id"],
                    "version": manifest["version"],
                    "repository": "OWNER/REPO",
                    "tag": f"v{manifest['version']}",
                    "asset": pack_out.name,
                    "sha256": sha,
                    "minPlinth": min_plinth or "0.1.0-beta.5",
                    "summary": {
                        "en": "Short English description.",
                        "zh": "简短中文说明。",
                    },
                }
                print(f"\nSubmit registry/{manifest['id']}.json to DEEIX-AI/plinth-registry")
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
    parser.add_argument("--min-plinth", metavar="VERSION", help="oldest tested desktop release for registration")
    args = parser.parse_args()
    try:
        check_folder(args.folder, args.pack, args.min_plinth)
    except (OSError, ValueError, KeyError, TypeError, zipfile.BadZipFile) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
