"""Check the resources shipped with the example packages without running their commands."""
import io
import json
from pathlib import Path
import re
import tomllib
import unittest
import zipfile

import catalog


class ExampleTests(unittest.TestCase):
    def test_plugin_resources(self):
        examples = Path("examples/plugins")
        plugins = sorted(p for p in examples.iterdir() if p.is_dir())
        self.assertTrue(plugins)
        for folder in plugins:
            with self.subTest(plugin=folder.name):
                data = catalog.pack(folder)
                manifest = catalog.inspect(data)
                self.assertEqual(manifest["id"], f"example.{folder.name}")
                with zipfile.ZipFile(io.BytesIO(data)) as package:
                    contributions = manifest["contributes"]
                    resources = list(contributions.get("themes", []))
                    resources.extend(s["path"] for s in contributions.get("snippets", []))
                    resources.extend(b["icon"] for b in contributions.get("buttons", []) if "icon" in b)
                    for name in resources:
                        self.assertTrue(package.read(name))
                    labels = set(re.findall(r'"%([^%"]+)%"', json.dumps(manifest)))
                    if labels:
                        for locale in ("en-US", "zh-CN"):
                            strings = json.loads(package.read(f"locales/{locale}.json"))
                            for label in labels:
                                self.assertTrue(strings[label].strip(), (locale, label))

    def test_theme_resources(self):
        themes = Path("examples/themes")
        self.assertTrue((themes / "dracula-theme.theme-dracula/LICENSE").read_bytes())
        for folder in themes.iterdir():
            if folder.is_dir():
                with self.subTest(theme=folder.name):
                    with (folder / "theme.toml").open("rb") as file:
                        self.assertEqual(tomllib.load(file)["id"], folder.name)
                    self.assertTrue((folder / "cover.webp").read_bytes())
