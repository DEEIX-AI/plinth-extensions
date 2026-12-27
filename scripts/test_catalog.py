import io
import json
import subprocess
import unittest
from unittest import mock
import zipfile
from pathlib import Path
import catalog


def sample_zip(contributions, resources, permissions=None, winc=None):
    manifest = dict(id="writer.paper", name="Paper", version="1.0.0",
                    contributes=contributions)
    if winc is not None:
        manifest["winc"] = winc
    if permissions is not None:
        manifest["permissions"] = permissions
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as archive:
        archive.writestr("plugin.json", json.dumps(manifest))
        for path, value in resources.items():
            archive.writestr(path, value if isinstance(value, str) else json.dumps(value))
    return buf.getvalue()


def sample_meta(data, **overrides):
    return {
        "id": "writer.paper", "version": "1.0.0", "sha256": catalog.digest(data),
        "summary": {"en": "Paper", "zh": "纸"}, "repository": "writer/paper",
        "tag": "v1", "asset": "paper.zip", **overrides,
    }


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

    def test_official_languages_share_one_release_and_host_minimum(self):
        language = dict(id="plinth.locale-test", official=True, categories=["languages"],
                        version="0.1.3", minPlinth="0.1.3")
        other = dict(language, id="plinth.locale-other")
        community = dict(language, id="writer.fr", official=False, version="1.0.0")
        theme = dict(language, id="plinth.theme-test", categories=["themes"], version="0.2.0")
        catalog.validate([language, other, community, theme])
        for change in (dict(version="0.3.3"), dict(minPlinth="0.1.0-beta.5")):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "official language"):
                catalog.validate([language, {**other, **change}])

    def test_official_languages_require_an_explicit_host_minimum(self):
        data = catalog.pack(Path("official/language-fr-FR"))
        manifest = catalog.inspect(data)
        meta = sample_meta(data, id=manifest["id"], version=manifest["version"], repository=catalog.REPO)
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            catalog.entry(data, meta, True)

    def test_theme_preview_from_archive(self):
        colors = dict(frame="#102030", card="#f0f4ff", text="#303030",
                      textMuted="#606060", accent="#808080", selection="#909090")
        data = sample_zip({"themes": ["paper.json"]}, {"paper.json": {"colors": colors}})
        preview = catalog.theme_preview(data, catalog.inspect(data))
        self.assertEqual(colors, preview)

    def test_native_theme_preview_uses_plain_palette_colors(self):
        palette = '''frame = "#21222c"
card = "#282a36"
text = "#f8f8f2"
text_muted = "#8f9abb"
accent = "#bd93f9"
selection = "#44475a"
'''
        for scheme, table in (("dark", "palette"), ("auto", "dark.palette")):
            with self.subTest(scheme=scheme):
                theme = f'color_scheme = "{scheme}"\n[{table}]\n' + palette
                data = sample_zip({"themes": ["theme.toml"]}, {"theme.toml": theme})
                self.assertEqual(catalog.theme_preview(data, catalog.inspect(data)), {
                    "frame": "#21222c", "card": "#282a36", "text": "#f8f8f2",
                    "textMuted": "#8f9abb", "accent": "#bd93f9", "selection": "#44475a",
                })
        data = sample_zip({"themes": ["theme.toml"]}, {"theme.toml": "[palette"})
        self.assertIsNone(catalog.theme_preview(data, catalog.inspect(data)))

    def test_community(self):
        data = sample_zip({"iconThemes": [{"id": "paper", "label": "Paper", "path": "icons.json"}]},
                          {"icons.json": {}, "README.md": "Paper", "LICENSE": "MIT"})
        meta = sample_meta(data)
        row = catalog.entry(data, meta, False)
        self.assertEqual(["icons"], row["categories"])
        with self.assertRaises(ValueError):
            catalog.entry(data, {**meta, "sha256": "0" * 64}, False)
        with self.assertRaises(ValueError):
            catalog.entry(data, {**meta, "version": "2.0.0"}, False)
        with self.assertRaises(ValueError):
            catalog.validate([row, row])

    def test_requires_readme_and_license_for_non_language_packs(self):
        icons = {"iconThemes": [{"id": "paper", "label": "Paper", "path": "icons.json"}]}
        for resources in ({"icons.json": {}},
                          {"icons.json": {}, "README.md": "Paper"},
                          {"icons.json": {}, "LICENSE": "MIT"},
                          {"icons.json": {}, "README.md": "Paper", "LICENSE": ""}):
            with self.subTest(resources=sorted(resources)):
                data = sample_zip(icons, resources)
                with self.assertRaisesRegex(ValueError, "README or LICENSE"):
                    catalog.entry(data, sample_meta(data), False)
        lang_data = sample_zip({"localizations": [{"locale": "fr-FR", "name": "Français", "dir": "ui"}]},
                               {"ui/main.ftl": "common-save = Enregistrer\n"})
        self.assertEqual(catalog.entry(lang_data, sample_meta(lang_data), False)["categories"], ["languages"])

    def test_resource_policy_rejects_permissions_and_unsupported_contributions(self):
        bad_cases = [
            ({"commands": [{"id": "x", "command": "echo", "args": ["hi"]}]}, [{"kind": "process", "command": "echo"}]),
            ({"formatters": [{"language": "markdown", "command": "prettier"}]}, [{"kind": "process", "command": "prettier"}]),
            ({"snippets": [{"language": "markdown", "path": "a.json"}]}, None),
            ({"themes": ["theme.toml"]}, [{"kind": "process", "command": "sh"}]),
            ({"localizations": [{"locale": "fr-FR", "name": "Français", "dir": "ui"}], "themes": ["theme.toml"]}, None),
        ]
        for contributes, permissions in bad_cases:
            with self.subTest(contributes=contributes, permissions=permissions):
                data = sample_zip(contributes, {"README.md": "Ext", "LICENSE": "MIT"}, permissions=permissions)
                with self.assertRaises(ValueError):
                    catalog.entry(data, sample_meta(data), False)

        legacy = sample_zip({"themes": ["theme.toml"]},
                            {"theme.toml": "", "README.md": "Theme", "LICENSE": "MIT"},
                            permissions=[], winc=">=0.3.0")
        row = catalog.entry(legacy, sample_meta(legacy), False)
        self.assertEqual(row["categories"], ["themes"])
        self.assertEqual(row["permissions"], [])

        overlay = sample_zip({"styleOverlays": ["dense.toml"]},
                             {"dense.toml": "", "README.md": "Overlay", "LICENSE": "MIT"})
        self.assertEqual(catalog.entry(overlay, sample_meta(overlay), False)["categories"], ["themes"])

    def test_publish_retries_transient_download_error(self):
        err = subprocess.CalledProcessError(22, "curl")
        with mock.patch.object(catalog, "download", side_effect=[err, err, b"ok"]) as dl, \
                mock.patch.object(catalog.time, "sleep") as sleep:
            self.assertEqual(catalog.download_published("o/r", "v1", "a.zip", attempts=3, delay=1.0), b"ok")
            self.assertEqual(dl.call_count, 3)
            self.assertEqual([c.args for c in sleep.call_args_list], [(1.0,), (2.0,)])
        with mock.patch.object(catalog, "download", side_effect=[err, err]) as dl, \
                mock.patch.object(catalog.time, "sleep"):
            with self.assertRaises(subprocess.CalledProcessError):
                catalog.download_published("o/r", "v1", "a.zip", attempts=2, delay=0.5)
            self.assertEqual(dl.call_count, 2)
