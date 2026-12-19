import io
import json
import unittest
import zipfile
from pathlib import Path
import catalog


def sample_zip(contributions, resources):
    manifest = dict(id="writer.paper", name="Paper", version="1.0.0",
                    winc=">=0.3.0", contributes=contributions)
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as archive:
        archive.writestr("plugin.json", json.dumps(manifest))
        for path, value in resources.items():
            archive.writestr(path, json.dumps(value))
    return buf.getvalue()


class CatalogTests(unittest.TestCase):
    def test_safe_paths(self):
        for name in ["../../x", "/tmp/file", "a\\file", ".hidden/x", "C:/test"]:
            with self.subTest(name=name):
                buf = io.BytesIO()
                with zipfile.ZipFile(buf, "w") as z:
                    z.writestr(name, b"x")
                with self.assertRaises(ValueError):
                    catalog.inspect(buf.getvalue())

    def test_official(self):
        folder = Path("official/language-fr-FR")
        data = catalog.pack(folder)
        self.assertEqual(data, catalog.pack(folder))
        manifest = catalog.inspect(data)
        self.assertEqual("plinth.locale-fr-fr", manifest["id"])
        with self.assertRaises(ValueError):
            catalog.entry(data, {}, False)

    def test_theme_preview_from_archive(self):
        colors = dict(frame="#102030", card="#f0f4ff", text="#303030",
                      textMuted="#606060", accent="#808080", selection="#909090")
        data = sample_zip({"themes": ["paper.json"]}, {"paper.json": {"colors": colors}})
        preview = catalog.theme_preview(data, catalog.inspect(data))
        self.assertEqual(colors, preview)

    def test_community(self):
        data = sample_zip({"iconThemes": [{"id": "paper", "label": "Paper", "path": "icons.json"}]},
                          {"icons.json": {}})
        meta = dict(id="writer.paper", version="1.0.0", sha256=catalog.digest(data),
                    summary={"en": "Paper", "zh": "纸"}, repository="writer/paper",
                    tag="v1", asset="paper.zip")
        row = catalog.entry(data, meta, False)
        self.assertEqual(["icons"], row["categories"])
        with self.assertRaises(ValueError):
            catalog.entry(data, {**meta, "sha256": "0" * 64}, False)
        with self.assertRaises(ValueError):
            catalog.entry(data, {**meta, "version": "2.0.0"}, False)
        with self.assertRaises(ValueError):
            catalog.validate([row, row])
