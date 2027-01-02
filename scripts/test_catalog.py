from contextlib import chdir
import io
import json
import subprocess
from tempfile import TemporaryDirectory
import unittest
from unittest import mock
import zipfile
from pathlib import Path
import catalog


def sample_zip(contributions, resources, permissions=None, winc=None, key="plinth.paper"):
    manifest = dict(id=key, name="Paper", version="1.0.0",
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


LISTING = {"en": "Paper", "zh": "纸"}


class CatalogTests(unittest.TestCase):
    def test_group_icons_match_the_desktop_schema(self):
        definitions = json.loads(Path("schemas/plugin.schema.json").read_bytes())["$defs"]
        panels = definitions["contributes"]["properties"]["panels"]
        groups = panels["items"]["properties"]["groups"]
        self.assertEqual(catalog.PANEL_GROUP_ICONS, set(groups["items"]["properties"]["icon"]["enum"]))

    def test_release_checker_uses_host_format_and_requires_activation(self):
        with TemporaryDirectory() as folder, chdir(folder):
            path = Path("dist/paper.zip")
            path.parent.mkdir()
            path.write_bytes(sample_zip({"themes": ["theme.toml"]}, {"theme.toml": "name='Paper'"}))
            row = dict(id="plinth.paper", version="1.0.0", asset=path.name)

            result = json.dumps(dict(row, compatible=True, canActivate=True))
            with mock.patch("subprocess.check_output", return_value=result) as run:
                catalog.check_release(row, "v0.1.5", "xtask")
                run.assert_called_with(["xtask", "plugin", "check", str(path)])
            with mock.patch("subprocess.check_output",
                            return_value=json.dumps(dict(row, compatible=True, canActivate=False))):
                with self.assertRaisesRegex(ValueError, "cannot activate"):
                    catalog.check_release(row, "v0.1.5", "xtask")

    def test_approved_resources_wait_for_the_first_supported_release(self):
        rows = [catalog.entry(catalog.pack(folder), json.loads((folder / "listing.json").read_text()))
                for folder in sorted(Path("plugins").iterdir()) if folder.is_dir()]
        official = [r for r in rows if not catalog.official_language(r)]
        self.assertEqual([r["id"] for r in official], ["plinth.book", "plinth.callouts"])
        self.assertEqual([r["minPlinth"] for r in official], ["0.1.5", "0.1.5"])
        lang = next(r for r in rows if catalog.official_language(r))
        with mock.patch.object(catalog, "published_rows", return_value={}):
            for target, expected in [("0.1.3", []), ("0.1.4", []), ("0.1.5", official)]:
                pack = dict(lang, minPlinth=target)
                self.assertEqual(catalog.publication([pack, *official], "v" + target), [pack, *expected])
        with mock.patch.object(catalog, "published_rows", return_value={r["id"]: r for r in rows}):
            self.assertEqual(catalog.publication(rows, None, "v0.1.6"), official)
            self.assertEqual(catalog.publication(rows, None, "v0.1.4"), [])
            with self.assertRaisesRegex(ValueError, "missing"):
                catalog.publication([dict(lang, minPlinth="0.1.4")], "v0.1.4")

    def test_records_advance_only_after_every_changed_asset_verifies(self):
        original = catalog.published_rows()
        new = [dict(original[key], version="2.0.0") for key in ("plinth.book", "plinth.callouts")]
        with TemporaryDirectory() as tmp, chdir(tmp):
            Path("releases").mkdir()
            for key, row in original.items():
                Path(f"releases/{key}.json").write_text(json.dumps(row))
            with mock.patch.object(catalog, "publish", side_effect=[None, ValueError("digest")]):
                with self.assertRaisesRegex(ValueError, "digest"):
                    catalog.publish_changes(new)
            self.assertEqual(catalog.published_rows(), original)
            with mock.patch.object(catalog, "publish") as upload:
                catalog.publish_changes([*new, original["plinth.locale-fr-fr"]])
                catalog.publish_changes(new)
                self.assertEqual(upload.call_count, 2)
                self.assertEqual(catalog.published_rows()["plinth.book"], new[0])

    def test_safe_paths(self):
        for name in ["../../x", "/tmp/file", "a\\file", ".hidden/x", "C:/test"]:
            with self.subTest(name=name):
                buf = io.BytesIO()
                with zipfile.ZipFile(buf, "w") as z:
                    z.writestr(name, b"x")
                with self.assertRaises(ValueError):
                    catalog.inspect(buf.getvalue())

    def test_registrations_are_rejected_before_any_download_or_packaging(self):
        with TemporaryDirectory() as tmp, chdir(tmp):
            Path("plugins").mkdir()
            Path("registry").mkdir()
            Path("registry/writer.paper.json").write_text("{}")
            with mock.patch.object(catalog, "download") as download:
                with self.assertRaisesRegex(ValueError, "plinth-registry"):
                    catalog.build()
                download.assert_not_called()
            self.assertFalse(Path("dist").exists())

    def test_official(self):
        folder = Path("plugins/language-fr-FR")
        data = catalog.pack(folder)
        self.assertEqual(data, catalog.pack(folder))
        manifest = catalog.inspect(data)
        self.assertEqual("plinth.locale-fr-fr", manifest["id"])
        row = catalog.entry(data, catalog.read_json((folder / "listing.json").read_bytes()))
        self.assertEqual(row["repository"], catalog.REPO)
        self.assertTrue(row["official"])
        self.assertEqual(row["sha256"], catalog.digest(data))
        self.assertEqual(row["asset"], catalog.language_tag(row["id"], row["version"]) + ".zip")

    def test_official_languages_share_one_release_and_host_minimum(self):
        language = dict(id="plinth.locale-test", official=True, categories=["languages"],
                        version="0.1.3", minPlinth="0.1.3")
        other = dict(language, id="plinth.locale-other")
        theme = dict(language, id="plinth.theme-test", categories=["themes"], version="0.2.0")
        catalog.validate([language, other, theme])
        for change in (dict(version="0.3.3"), dict(minPlinth="0.1.0-beta.5")):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "official language"):
                catalog.validate([language, {**other, **change}])

    def test_official_languages_require_an_explicit_host_minimum(self):
        data = catalog.pack(Path("plugins/language-fr-FR"))
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            catalog.entry(data, LISTING)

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

    def test_official_only(self):
        data = catalog.pack(Path("tests/fixtures/theme"))
        with self.assertRaisesRegex(ValueError, "official"):
            catalog.entry(data, LISTING)
        data = sample_zip({"iconThemes": [{"id": "paper", "label": "Paper", "path": "icons.json"}]},
                          {"icons.json": {"defaults": {"file": "note.svg"}},
                           "note.svg": '<svg xmlns="http://www.w3.org/2000/svg" width="12" height="12"/>',
                           "README.md": "Paper", "LICENSE": "MIT"})
        row = catalog.entry(data, LISTING)
        self.assertEqual(["icons"], row["categories"])
        self.assertEqual("plinth.paper-v1.0.0.zip", row["asset"])
        with self.assertRaisesRegex(ValueError, "duplicate"):
            catalog.validate([row, row])
        with mock.patch.object(catalog, "published_rows", return_value={"other.pack": {"official": False}}):
            with self.assertRaisesRegex(ValueError, "community"):
                catalog.validate([row])

    def test_requires_readme_and_license_for_non_language_packs(self):
        icons = {"iconThemes": [{"id": "paper", "label": "Paper", "path": "icons.json"}]}
        for resources in ({"icons.json": {}},
                          {"icons.json": {}, "README.md": "Paper"},
                          {"icons.json": {}, "LICENSE": "MIT"},
                          {"icons.json": {}, "README.md": "Paper", "LICENSE": ""}):
            with self.subTest(resources=sorted(resources)):
                data = sample_zip(icons, resources)
                with self.assertRaisesRegex(ValueError, "README or LICENSE"):
                    catalog.entry(data, LISTING)
        lang_data = sample_zip({"localizations": [{"locale": "fr-FR", "name": "Français", "dir": "ui"}]},
                               {"ui/main.ftl": "common-save = Enregistrer\n"})
        catalog.check_docs(lang_data, ["languages"])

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
                    catalog.entry(data, LISTING)

        legacy = sample_zip({"themes": ["theme.toml"]},
                            {"theme.toml": "schema_version = 2", "README.md": "Theme", "LICENSE": "MIT"},
                            permissions=[], winc=">=0.3.0")
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            catalog.entry(legacy, LISTING)
        row = catalog.entry(legacy, dict(LISTING, minPlinth="0.1.5"))
        self.assertEqual(row["categories"], ["themes"])
        self.assertEqual(row["permissions"], [])

        overlay = sample_zip({"styleOverlays": ["dense.toml"]},
                             {"dense.toml": "", "README.md": "Overlay", "LICENSE": "MIT"})
        self.assertEqual(catalog.entry(overlay, LISTING)["categories"], ["themes"])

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

    @mock.patch.object(catalog, "OFFICIAL_RESOURCES", {})
    @mock.patch.object(catalog, "OFFICIAL_LOCALES", ())
    def test_release_excludes_examples_and_refuses_unlisted_assets(self):
        with TemporaryDirectory() as tmp, chdir(tmp):
            Path("plugins").mkdir()
            Path("examples").mkdir()
            Path("examples/plugin.json").write_text("{}")
            self.assertEqual(catalog.build(), [])
            self.assertEqual(list(Path("dist").iterdir()), [])
            stale = Path("dist/example.actions.zip")
            stale.write_bytes(b"not an official release")
            with self.assertRaisesRegex(ValueError, "unlisted file"):
                catalog.build()
            self.assertEqual(stale.read_bytes(), b"not an official release")

    @mock.patch.object(catalog, "OFFICIAL_RESOURCES", {})
    def test_release_inventory_requires_exact_approved_folders_and_ids(self):
        import shutil
        source = Path("plugins/language-fr-FR").resolve()
        with TemporaryDirectory() as tmp, chdir(tmp), mock.patch.object(catalog, "OFFICIAL_LOCALES", ("fr-FR",)):
            folder = Path("plugins/language-fr-FR")
            folder.parent.mkdir()
            with self.assertRaisesRegex(ValueError, "inventory"):
                catalog.build()
            shutil.copytree(source, folder)
            extra = Path("plugins/paper")
            extra.mkdir()
            with self.assertRaisesRegex(ValueError, "inventory"):
                catalog.build()
            extra.rmdir()
            note = folder / "note.md"
            note.write_text("Extra content")
            with self.assertRaisesRegex(ValueError, "unexpected files"):
                catalog.build()
            note.unlink()
            manifest = folder / "plugin.json"
            manifest.write_text(manifest.read_text().replace("plinth.locale-fr-fr", "plinth.locale-es-es"))
            with self.assertRaisesRegex(ValueError, "invalid language pack identity"):
                catalog.build()
            self.assertEqual(list(Path("dist").iterdir()), [])

    def test_official_prefix_does_not_make_examples_publishable(self):
        for key in ("plinth.example.notes", "plinth.example.actions", "plinth.example.rows"):
            with self.subTest(key=key), self.assertRaisesRegex(ValueError, "example packages"):
                catalog.entry(sample_zip({"themes": ["paper.json"]}, {}, key=key), LISTING)

    def test_publishing_stops_before_upload_when_an_archive_is_replaced(self):
        source = Path("plugins/language-fr-FR")
        row = catalog.entry(catalog.pack(source), json.loads((source / "listing.json").read_bytes()))
        with TemporaryDirectory() as tmp, chdir(tmp), mock.patch.object(catalog.subprocess, "run") as run:
            Path("dist").mkdir()
            (Path("dist") / row["asset"]).write_bytes(b"example package")
            with self.assertRaisesRegex(ValueError, "unverified official ZIP"):
                catalog.publish(row)
            run.assert_not_called()

    def test_official_packages_cannot_embed_examples_or_test_packages(self):
        for path in ("examples/paper.md", "testdata/example.actions/note.md", "extra/plugin.json", "notes.zip"):
            with self.subTest(path=path), self.assertRaisesRegex(ValueError, "embedded package"):
                data = sample_zip({"themes": ["paper.json"]},
                                  {path: "demo", "paper.json": {}, "README.md": "Paper", "LICENSE": "MIT"})
                catalog.entry(data, LISTING)

    def test_templates_have_an_explicit_supported_host_and_a_single_category(self):
        data = sample_zip({"templates": [{"id": "note", "title": "Note", "path": "note.md"}],
                           "panels": [{"id": "notes", "title": "Notes", "actions": ["note"]}]},
                          {"note.md": "Note", "README.md": "Notes", "LICENSE": "MIT"})
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            catalog.entry(data, LISTING)
        row = catalog.entry(data, dict(LISTING, minPlinth="1.2.3"))
        self.assertEqual(row["categories"], ["templates"])
