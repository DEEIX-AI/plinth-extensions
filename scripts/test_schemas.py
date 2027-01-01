"""Validate catalog JSON Schemas and repository metadata using stdlib only."""
import json
from pathlib import Path
import re
import unittest

import catalog

SCHEMAS_DIR = Path("schemas")


def load_schema(name):
    data = catalog.read_json((SCHEMAS_DIR / name).read_bytes())
    return data


def iter_patterns(node, path="$"):
    if isinstance(node, dict):
        for key, value in node.items():
            if key == "pattern" and isinstance(value, str):
                yield path + ".pattern", value
            else:
                yield from iter_patterns(value, f"{path}.{key}")
    elif isinstance(node, list):
        for idx, item in enumerate(node):
            yield from iter_patterns(item, f"{path}[{idx}]")


def check_value(value, schema, where="$"):
    """Validate the JSON Schema subset used by schemas/*.schema.json."""
    if "const" in schema and value != schema["const"]:
        raise AssertionError(f"{where}: expected const {schema['const']!r}, got {value!r}")
    if "enum" in schema and value not in schema["enum"]:
        raise AssertionError(f"{where}: {value!r} not in enum {schema['enum']!r}")
    if "not" in schema:
        try:
            check_value(value, schema["not"], where)
        except AssertionError:
            pass
        else:
            raise AssertionError(f"{where}: matched forbidden subschema {schema['not']!r}")

    kind = schema.get("type")
    if kind == "string" and not isinstance(value, str):
        raise AssertionError(f"{where}: expected string, got {type(value).__name__}")
    if isinstance(value, str):
        if "minLength" in schema and len(value) < schema["minLength"]:
            raise AssertionError(f"{where}: shorter than {schema['minLength']}")
        if "maxLength" in schema and len(value) > schema["maxLength"]:
            raise AssertionError(f"{where}: longer than {schema['maxLength']}")
        if "pattern" in schema and not re.search(schema["pattern"], value):
            raise AssertionError(f"{where}: {value!r} does not match {schema['pattern']!r}")
    if kind == "boolean":
        if not isinstance(value, bool):
            raise AssertionError(f"{where}: expected boolean, got {type(value).__name__}")
    elif kind == "object":
        if not isinstance(value, dict):
            raise AssertionError(f"{where}: expected object, got {type(value).__name__}")
        for req in schema.get("required", []):
            if req not in value:
                raise AssertionError(f"{where}: missing required key {req!r}")
        props = schema.get("properties", {})
        if schema.get("additionalProperties") is False:
            extra = set(value) - set(props)
            if extra:
                raise AssertionError(f"{where}: unexpected keys {sorted(extra)}")
        for k, v in value.items():
            if k in props:
                check_value(v, props[k], f"{where}.{k}")
    elif kind == "array":
        if not isinstance(value, list):
            raise AssertionError(f"{where}: expected array, got {type(value).__name__}")
        if "minItems" in schema and len(value) < schema["minItems"]:
            raise AssertionError(f"{where}: fewer than {schema['minItems']} items")
        if "maxItems" in schema and len(value) > schema["maxItems"]:
            raise AssertionError(f"{where}: more than {schema['maxItems']} items")
        if schema.get("uniqueItems"):
            encoded = [json.dumps(item, sort_keys=True) for item in value]
            if len(encoded) != len(set(encoded)):
                raise AssertionError(f"{where}: duplicate items")
        if "items" in schema:
            for idx, item in enumerate(value):
                check_value(item, schema["items"], f"{where}[{idx}]")


class SchemaTests(unittest.TestCase):
    def test_all_schemas_parse_and_compile_patterns(self):
        names = (
            "listing.schema.json",
            "index.schema.json",
            "plugin.schema.json",
            "icon-theme-v1.schema.json",
            "theme-v1.schema.json",
            "theme-v2.schema.json",
        )
        for name in names:
            with self.subTest(schema=name):
                schema = load_schema(name)
                self.assertEqual(schema.get("$schema"), "https://json-schema.org/draft/2020-12/schema")
                self.assertTrue(schema.get("title"))
                for path, pattern in iter_patterns(schema):
                    with self.subTest(path=path, pattern=pattern):
                        self.assertNotIn("(?i", pattern, "use ECMA-262 compatible regexes")
                        # Python's stdlib re does not support ECMA-262 \p{...} Unicode property escapes.
                        if r"\p{" not in pattern:
                            re.compile(pattern)

    def test_official_listings_match_schema(self):
        schema = load_schema("listing.schema.json")
        listings = sorted(Path("official").glob("*/listing.json"))
        self.assertTrue(listings)
        for path in listings:
            with self.subTest(listing=str(path)):
                check_value(catalog.read_json(path.read_bytes()), schema, str(path))

    def test_index_only_accepts_approved_official_releases(self):
        schema = load_schema("index.schema.json")["properties"]["extensions"]["items"]
        row = catalog.read_json(Path("index.json").read_bytes())["extensions"][0]
        for change in (dict(id="plinth.example.notes"),
                       dict(official=False), dict(categories=["scripts"]), dict(id="plinth.paper")):
            with self.subTest(change=change), self.assertRaises(AssertionError):
                check_value(dict(row, **change), schema)

    def test_index_matches_schema(self):
        schema = load_schema("index.schema.json")
        data = catalog.read_json(Path("index.json").read_bytes())
        check_value(data, schema, "index.json")
        for name in catalog.OFFICIAL_RESOURCES:
            folder = Path("official") / name
            row = catalog.entry(catalog.pack(folder), json.loads((folder / "listing.json").read_text()))
            check_value(row, schema["properties"]["extensions"]["items"], name)
