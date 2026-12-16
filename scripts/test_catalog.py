import io
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch
import catalog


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
        folder = Path("official/icons-folio")
        data = catalog.pack(folder)
        self.assertEqual(data, catalog.pack(folder))
        manifest = catalog.inspect(data)
        self.assertEqual("plinth.icons-folio", manifest["id"])
        with self.assertRaises(ValueError):
            catalog.entry(data, {}, False)

    def test_theme_preview_from_archive(self):
        data = catalog.pack(Path("official/theme-tide"))
        preview = catalog.theme_preview(data, catalog.inspect(data))
        self.assertEqual("#192F39", preview["card"])
        self.assertEqual(6, len(preview))

    def test_community(self):
        data = catalog.pack(Path("official/icons-folio"))
        manifest = {**catalog.inspect(data), "id": "writer.paper"}
        meta = dict(id="writer.paper", version=manifest["version"], sha256=catalog.digest(data),
                    summary={"en": "Paper", "zh": "纸"}, repository="writer/paper",
                    tag="v1", asset="paper.zip")
        with patch("catalog.inspect", return_value=manifest):
            row = catalog.entry(data, meta, False)
            self.assertEqual(["icons"], row["categories"])
            with self.assertRaises(ValueError):
                catalog.entry(data, {**meta, "sha256": "0" * 64}, False)
            with self.assertRaises(ValueError):
                catalog.entry(data, {**meta, "version": "2.0.0"}, False)
            with self.assertRaises(ValueError):
                catalog.validate([row, row])
