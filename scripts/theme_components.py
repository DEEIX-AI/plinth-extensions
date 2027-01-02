"""Check the component declarations added by theme format 2, using the shipped limits."""
import json
from pathlib import Path
import re

from catalog import require


def _palettes(theme, label):
    """Components use each active palette independently, including alternate colorways."""
    scheme = theme["color_scheme"]
    modes = ("light", "dark") if scheme == "auto" else (scheme,)
    for mode in modes:
        if scheme == "auto":
            yield f"{label}.{mode}.palette", theme[mode]["palette"]
        else:
            yield f"{label}.palette", theme["palette"]
    colorways = theme.get("colorways", [])
    require(isinstance(colorways, list), f"{label}.colorways: expected array")
    for i, choice in enumerate(colorways):
        path = f"{label}.colorways[{i}]"
        require(isinstance(choice, dict), f"{path}: expected table")
        for mode in modes:
            palette = choice.get(mode)
            require(isinstance(palette, dict), f"{path}.{mode}: expected palette")
            yield f"{path}.{mode}", palette


def check_components(theme, label):
    typography = theme.get("typography", {})
    require(isinstance(typography, dict), f"{label}.typography: expected table")
    keys = ("shape", "components", "border")
    schema = Path(__file__).resolve().parents[1] / "schemas/theme-v2.schema.json"
    v2 = json.loads(schema.read_bytes())
    shared = v2["$defs"]

    def check(value, rule, path):
        if rule.get("type") == "object":
            require(isinstance(value, dict), f"{path}: expected table")
            for name, child in value.items():
                require(name in rule["properties"], f"{path}.{name}: unknown component field")
                check(child, rule["properties"][name], f"{path}.{name}")
        elif rule.get("$ref") == "#/$defs/border_style":
            require(value in shared["border_style"]["enum"], f"{path}: invalid border style")
        elif rule.get("$ref") == "#/$defs/color":
            patterns = [r.get("pattern", shared["literal"]["pattern"]) for r in shared["color"]["anyOf"]]
            require(isinstance(value, str) and any(re.fullmatch(p, value) for p in patterns),
                    f"{path}: invalid color or reference")
            if value.startswith("$ink."):
                ink = value.removeprefix("$ink.")
                for where, palette in _palettes(theme, label):
                    inks = palette.get("inks", {})
                    require(isinstance(inks, dict) and ink in inks,
                            f"{path}: unknown palette ink {value} in {where}")
                    require(isinstance(inks[ink], str) and re.fullmatch(shared["literal"]["pattern"], inks[ink]),
                            f"{where}.inks.{ink}: expected color literal")
        else:
            types = (int,) if rule["type"] == "integer" else (int, float)
            require(type(value) in types and rule["minimum"] <= value <= rule["maximum"],
                    f"{path}: expected {rule['type']} between {rule['minimum']} and {rule['maximum']}")

    for key in keys:
        if key in theme:
            check(theme[key], v2["properties"][key], f"{label}.{key}")
    if "ui" in typography:
        check(typography["ui"], v2["$defs"]["ui"], f"{label}.typography.ui")

    def check_geometry(table, path):
        require(isinstance(table, dict), f"{path}: expected table")
        layout = table.get("layout", {})
        require(isinstance(layout, dict), f"{path}.layout: expected table")
        for field in layout:
            require(field in v2["properties"]["layout"]["properties"],
                    f"{path}.layout.{field}: unknown layout field")
        elements = table.get("elements", {})
        require(isinstance(elements, dict), f"{path}.elements: expected table")
        for name, fields in elements.items():
            require(isinstance(fields, dict), f"{path}.elements.{name}: expected table")
            if name in v2["properties"]["components"]["properties"]:
                require("radius" not in fields, f"{path}.elements.{name}.radius: use components.{name}.radius")
        if table is not theme:
            typo = table.get("typography", {})
            require(isinstance(typo, dict) and "ui" not in typo, f"{path}.typography: invalid preset")
            for key in keys:
                require(key not in table, f"{path}.{key}: only allowed at theme root")

    check_geometry(theme, label)
    groups = theme.get("option_groups", [])
    require(isinstance(groups, list), f"{label}.option_groups: expected array")
    for i, group in enumerate(groups):
        path = f"{label}.option_groups[{i}]"
        check_geometry(group, path)
        choices = group.get("choices", [])
        require(isinstance(choices, list), f"{path}.choices: expected array")
        for j, choice in enumerate(choices):
            check_geometry(choice, f"{path}.choices[{j}]")
