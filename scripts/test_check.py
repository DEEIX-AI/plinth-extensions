"""Tests for scripts/check.py zero-Rust local checker and packer."""
from contextlib import redirect_stdout
import hashlib
import io
import json
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory
import unittest
import zipfile

import check


class CheckToolTests(unittest.TestCase):
    def test_valid_repo_packages(self):
        manifest, groups, _ = check.check_extension(Path("examples/plugins/warm-paper"))
        self.assertEqual(manifest["id"], "example.warm-paper")
        self.assertEqual(groups, ["themes"])
        manifest, groups, _ = check.check_extension(Path("official/language-fr-FR"))
        self.assertEqual(manifest["id"], "plinth.locale-fr-fr")
        self.assertEqual(groups, ["languages"])

    def test_valid_standalone_themes(self):
        for name in ("plinth.ash", "plinth.han"):
            folder = Path("examples/themes") / name
            check.check_theme_toml((folder / "theme.toml").read_bytes(), "theme.toml", expected_id=name)

    def test_pack_outputs_reproducible_zip_with_sha256(self):
        with TemporaryDirectory() as tmp:
            out = Path(tmp) / "warm-paper.zip"
            with redirect_stdout(io.StringIO()) as output:
                check.check_folder(Path("examples/plugins/warm-paper"), out)
            marker = "Submit registry/example.warm-paper.json to DEEIX-AI/plinth-registry"
            self.assertIn(marker, output.getvalue())
            registration = json.loads(output.getvalue().split(marker)[1])
            self.assertTrue(out.is_file())
            with zipfile.ZipFile(out) as archive:
                self.assertIn("plugin.json", archive.namelist())
                self.assertIn("theme.toml", archive.namelist())
                self.assertIn("README.md", archive.namelist())
                self.assertIn("LICENSE", archive.namelist())
            digest_a = hashlib.sha256(out.read_bytes()).hexdigest()
            out2 = Path(tmp) / "warm-paper-2.zip"
            self.assertEqual(registration["asset"], out.name)
            self.assertEqual(registration["sha256"], digest_a)
            with redirect_stdout(io.StringIO()):
                check.check_folder(Path("examples/plugins/warm-paper"), out2)
            self.assertEqual(digest_a, hashlib.sha256(out2.read_bytes()).hexdigest())

    def test_rejects_standalone_theme_pack(self):
        with TemporaryDirectory() as tmp:
            with self.assertRaisesRegex(ValueError, "plugin.json"):
                check.check_folder(Path("examples/themes/plinth.ash"), Path(tmp) / "ash.zip")

    def test_rejects_missing_referenced_file_and_docs(self):
        with TemporaryDirectory() as tmp:
            ext = Path(tmp) / "bad"
            shutil.copytree(Path("examples/plugins/warm-paper"), ext)
            (ext / "theme.toml").unlink()
            with self.assertRaisesRegex(ValueError, "missing theme file"):
                check.check_extension(ext)

            ext2 = Path(tmp) / "nodocs"
            shutil.copytree(Path("examples/plugins/warm-paper"), ext2)
            (ext2 / "LICENSE").unlink()
            with self.assertRaisesRegex(ValueError, "README or LICENSE"):
                check.check_extension(ext2)

    def test_rejects_invalid_theme_toml(self):
        base = '''schema_version = 1
id = "acme.test"
name = "Test"
version = "1.0.0"
color_scheme = "{scheme}"
'''
        palette = '''frame = "#f5f5f5"
card = "#ffffff"
text = "#222222"
text_muted = "#666666"
accent = "#336699"
'''
        with self.assertRaisesRegex(ValueError, "color_scheme"):
            check.check_theme_toml((base.format(scheme="both") + "[palette]\n" + palette).encode(), "theme.toml")
        with self.assertRaisesRegex(ValueError, "paragraph_gap"):
            bad = base.format(scheme="light") + "[palette]\n" + palette + "[typography]\nparagraph_gap = 12.0\n"
            check.check_theme_toml(bad.encode(), "theme.toml")
        with self.assertRaisesRegex(ValueError, "top-level"):
            bad = base.format(scheme="auto") + "[palette]\n" + palette
            check.check_theme_toml(bad.encode(), "theme.toml")
