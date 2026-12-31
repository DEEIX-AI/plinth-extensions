"""Check referenced theme and icon files in the ZIP before catalog submission."""
import json
import re
from xml.etree import ElementTree
from pathlib import PurePosixPath


def check_assets(archive, items):
    """Validate files and report whether the package needs interface icon support."""
    has_ui_icons = False

    def resource(path):
        if not isinstance(path, str) or path not in names:
            raise ValueError(f"missing resource: {path}")
        if not 0 < archive.getinfo(path).file_size <= 256 * 1024:
            raise ValueError(f"empty or oversized resource: {path}")
        return archive.read(path).decode("utf-8")

    names = set(archive.namelist())
    for path in items.get("themes", []):
        if not isinstance(path, str):
            raise ValueError("invalid theme path")
        if path.endswith(".toml"):
            continue
        source = resource(path)
        # Strip JSONC comments and trailing commas without changing quoted strings.
        string = r'"(?:[^"\\]|\\.)*"'
        source = re.sub(string + r"|//[^\n]*|/\*.*?\*/",
                        lambda m: m[0] if m[0].startswith('"') else " ", source, flags=re.S)
        source = re.sub(string + r"|,(?=\s*[}\]])",
                        lambda m: m[0] if m[0].startswith('"') else "", source)
        theme = json.loads(source)
        if not isinstance(theme, dict) or not isinstance(theme.get("colors", {}), dict):
            raise ValueError(f"{path}: expected a theme with a colors object")

    mapped, assets = 0, set()
    groups = {"fileNames", "fileExtensions", "folderNames", "folderNamesExpanded", "uiIcons"}
    ids = set()
    if len(items.get("iconThemes", [])) > 32:
        raise ValueError("too many icon themes")
    for item in items.get("iconThemes", []):
        if (not isinstance(item, dict) or item.keys() != {"id", "path", "label"}
                or not isinstance(item["id"], str) or not re.fullmatch("[a-z0-9_-]+", item["id"])
                or item["id"] in ids or not isinstance(item["path"], str)
                or not isinstance(item["label"], str) or not item["label"].strip()):
            raise ValueError("invalid icon theme declaration")
        ids.add(item["id"])
        path = item["path"].removeprefix("./")
        theme = json.loads(resource(path))
        if isinstance(theme, dict) and "$schema" in theme:
            if not isinstance(theme.pop("$schema"), str):
                raise ValueError(f"invalid icon schema reference: {path}")
        if not isinstance(theme, dict) or theme.keys() - {"defaults", "light", "dark"}:
            raise ValueError(f"invalid icon theme: {path}")
        before = mapped
        for palette in theme.values():
            if not isinstance(palette, dict) or palette.keys() - groups - {"file", "folder", "folderExpanded"}:
                raise ValueError(f"invalid icon map: {path}")
            for key, value in palette.items():
                if key in groups and not isinstance(value, dict):
                    raise ValueError(f"invalid {key}: {path}")
                if key == "uiIcons":
                    has_ui_icons = True
                    for name in value:
                        if len(name) > 64 or not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", name):
                            raise ValueError(f"invalid interface icon name: {name}")
                for icon in value.values() if key in groups else [value]:
                    if not isinstance(icon, str) or any(part in ("", ".", "..") for part in icon.split("/")):
                        raise ValueError(f"invalid icon path: {path}")
                    asset = str(PurePosixPath(path).parent / icon)
                    mapped += 1
                    if mapped > 8192:
                        raise ValueError("too many icon mappings")
                    if asset in assets:
                        continue
                    assets.add(asset)
                    if asset not in names or not 0 < archive.getinfo(asset).file_size <= 256 * 1024:
                        raise ValueError(f"missing or invalid icon: {asset}")
                    if len(assets) > 512:
                        raise ValueError("too many icons")
                    if asset.lower().endswith(".svg"):
                        source = resource(asset)
                        if "<!DOCTYPE" in source:
                            raise ValueError(f"invalid SVG: {asset}")
                        try:
                            svg = ElementTree.fromstring(source)
                        except ElementTree.ParseError as error:
                            raise ValueError(f"invalid SVG: {asset}") from error
                        blocked = {"image", "script", "foreignObject", "use"}
                        if (svg.tag.split("}")[-1] != "svg"
                                or any(node.tag.split("}")[-1] in blocked for node in svg.iter())):
                            raise ValueError(f"expected standalone SVG: {asset}")
                    else:
                        data = archive.read(asset)
                        if (len(data) < 33 or not data.startswith(b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR")
                                or not 0 < int.from_bytes(data[16:20], "big") <= 1024
                                or not 0 < int.from_bytes(data[20:24], "big") <= 1024):
                            raise ValueError(f"invalid PNG header or dimensions: {asset}")
        if mapped == before:
            raise ValueError(f"empty icon map: {path}")
    return has_ui_icons
