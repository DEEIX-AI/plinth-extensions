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
    def test_localization_needs_a_public_key_in_the_declared_directory(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp) / "pack"
            shutil.copytree(Path("official/language-fr-FR"), folder)
            file = folder / "ui/main.ftl"
            (folder / "ui/extra").mkdir()
            shutil.copy(file, folder / "ui/extra/unused.ftl")
            file.write_text("# app-move-button = ignored\ntest-key = test\n")
            out = Path(tmp) / "lang.zip"
            with self.assertRaisesRegex(ValueError, "no matching Plinth messages"):
                check.check_folder(folder, out)
            self.assertFalse(out.exists())
            file.write_text("app-move-button = Déplacer\n")
            check.check_extension(folder)

    def test_rejects_a_color_in_place_of_a_backdrop_table(self):
        theme = Path("examples/plugins/warm-paper/theme.toml").read_text()
        theme = theme.replace("[palette]", '[palette]\nbackdrop = { stops = ["#111111", "#222222", "#333333"] }')
        check.check_theme_toml(theme.encode(), "desktop")
        broken = theme.replace("backdrop = ", 'backdrop = "#007c7a" # ')
        with self.assertRaisesRegex(ValueError, "backdrop"):
            check.check_theme_toml(broken.encode(), "desktop")

    def test_valid_repo_packages(self):
        manifest, groups, _, _ = check.check_extension(Path("examples/plugins/warm-paper"))
        self.assertEqual(manifest["id"], "example.warm-paper")
        self.assertEqual(groups, ["themes"])
        manifest, groups, _, _ = check.check_extension(Path("official/language-fr-FR"))
        self.assertEqual(manifest["id"], "plinth.locale-fr-fr")
        self.assertEqual(groups, ["languages"])

    def test_all_shipped_toml_themes_use_the_current_schema(self):
        for root in ("official", "examples"):
            for path in Path(root).rglob("theme.toml"):
                with self.subTest(path=path):
                    check.check_theme_toml(path.read_bytes(), str(path))

    def test_check_blocks_bundled_examples_before_packing(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp) / "extension"
            shutil.copytree(Path("examples/plugins/warm-paper"), folder)
            out = Path(tmp) / "package.zip"
            for name in ("examples/note.md", "extra/testdata/icon", "extras/Plugin.json", "kit.ZIP"):
                path = folder / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text("fixture")
                with self.subTest(name=name), self.assertRaisesRegex(ValueError, "embedded package"):
                    check.check_folder(folder, out)
                self.assertFalse(out.exists())
                path.unlink()

    def test_v2_components_pack_and_reject_mixed_or_invalid_declarations(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp) / "sample"
            shutil.copytree("examples/plugins/warm-paper", folder)
            path = folder / "theme.toml"
            v2 = path.read_text()
            path.write_text(v2 + """
[shape]
radius = 0
[components.editor]
border_width = 0.5
[components.settings.sidebar]
text = "$text"
[components.file_tree.selected]
radius = 2
[typography.ui]
size = 14
""")
            _, _, data, _ = check.check_extension(folder)
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                self.assertEqual(archive.read("theme.toml"), path.read_bytes())
            for reason, extra in (
                ("radius", "[shape]\nradius = true"),
                ("radius", "[components.control]\nradius = 17"),
                ("size", "[typography.ui]\nsize = 10"),
                ("text", "[components.settings.sidebar]\ntext = 'bad'"),
                ("unknown palette ink", "[components.settings.sidebar]\nbg = '$ink.missing'"),
                ("unknown", "[components.unknown]\nradius = 0"),
                ("tree_radius", "[layout]\ntree_radius = 0"),
                ("radius", "[[option_groups]]\n[[option_groups.choices]]\n[option_groups.choices.elements.table]\nradius = 2"),
            ):
                with self.subTest(extra=extra), self.assertRaisesRegex(ValueError, reason):
                    check.check_theme_toml((v2 + "\n" + extra).encode(), "theme")
            with self.assertRaisesRegex(ValueError, "schema_version"):
                check.check_theme_toml(v2.replace("schema_version = 2", "schema_version = 1").encode(), "theme")

    def test_v2_component_ink_must_resolve_in_each_palette(self):
        source = Path("examples/themes/plinth.ash/theme.toml").read_text()
        source += "\n[components.settings.sidebar]\nbg = '$ink.paper'\n[light.palette.inks]\npaper = '#fafafa'\n"
        with self.assertRaisesRegex(ValueError, "dark.palette"):
            check.check_theme_toml(source.encode(), "theme")
        source += "[dark.palette.inks]\npaper = '#161616'\n"
        check.check_theme_toml(source.encode(), "theme")
        source += "[[colorways]]\nid = 'quiet'\nname = 'Quiet'\n[colorways.light]\n"
        with self.assertRaisesRegex(ValueError, r"colorways\[0\].light"):
            check.check_theme_toml(source.encode(), "theme")

    def test_valid_standalone_themes(self):
        for name in ("plinth.ash", "plinth.han"):
            folder = Path("examples/themes") / name
            check.check_theme_toml((folder / "theme.toml").read_bytes(), "theme.toml", expected_id=name)

    def test_pack_outputs_reproducible_zip_with_sha256(self):
        with TemporaryDirectory() as tmp:
            out = Path(tmp) / "warm-paper.zip"
            with redirect_stdout(io.StringIO()) as output:
                check.check_folder(Path("examples/plugins/warm-paper"), out)
            self.assertIn("Local example only", output.getvalue())
            self.assertNotIn("Submit registry/", output.getvalue())
            self.assertTrue(out.is_file())
            with zipfile.ZipFile(out) as archive:
                self.assertIn("plugin.json", archive.namelist())
                self.assertIn("theme.toml", archive.namelist())
                self.assertIn("README.md", archive.namelist())
                self.assertIn("LICENSE", archive.namelist())
            digest_a = hashlib.sha256(out.read_bytes()).hexdigest()
            out2 = Path(tmp) / "warm-paper-2.zip"
            self.assertIn(digest_a, output.getvalue())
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
        base = '''schema_version = 2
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


class TemplateToolTests(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.folder = Path(tmp.name) / "notes"
        self.folder.mkdir()
        self.zip = self.folder.parent / "notes.zip"
        self.template = dict(id="entry", title="%insert%", path="note.md")
        self.panel = dict(id="notes", title="Notes", actions=["entry"])
        self.items = dict(templates=[self.template], panels=[self.panel])
        self.manifest = dict(id="author.notes", name="Notes", version="1.0.0", contributes=self.items)
        (self.folder / "README.md").write_text("Notes")
        (self.folder / "LICENSE").write_text("MIT")
        (self.folder / "note.md").write_text("{{date}} {{cursor}}")
        (self.folder / "locales").mkdir()
        (self.folder / "locales/zh-CN.json").write_text('{"insert":"插入笔记"}', encoding="utf-8")

    def output(self, minimum=None):
        (self.folder / "plugin.json").write_text(json.dumps(self.manifest))
        with redirect_stdout(io.StringIO()) as output:
            check.check_folder(self.folder, self.zip, minimum)
        return output.getvalue()

    def test_grouped_template_actions(self):
        group = dict(title="%insert%", icon="quote", actions=["entry"])
        self.panel.pop("actions")
        self.panel["groups"] = [group]
        self.assertIn("[templates]", self.output("0.1.5"))
        for groups in ([], [group, group], [dict(group, icon="custom")],
                       [dict(group, actions=["missing"])], [dict(group, title="")]):
            self.panel["groups"] = groups
            with self.subTest(groups=groups), self.assertRaises(ValueError):
                self.output("0.1.5")

    def test_toml_theme_registration_needs_a_compatible_desktop(self):
        self.items.clear()
        self.items["themes"] = ["theme.toml"]
        shutil.copyfile("examples/plugins/warm-paper/theme.toml", self.folder / "theme.toml")
        self.assertNotIn("Submit registry/", self.output())
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            self.output("0.1.4")
        self.assertIn("Submit registry/", self.output("0.1.5"))

    def test_interface_icons_require_a_compatible_host_and_valid_names(self):
        self.items.clear()
        self.items["iconThemes"] = [dict(id="ink", label="Ink", path="icons.json")]
        (self.folder / "note.svg").write_text('<svg xmlns="http://www.w3.org/2000/svg"/>')
        mapping = self.folder / "icons.json"
        mapping.write_text('{"dark":{"uiIcons":{"folder-tree":"note.svg"}}}')
        self.assertNotIn("Submit registry/", self.output())
        with self.assertRaisesRegex(ValueError, "minPlinth"):
            self.output("0.1.4")
        self.assertIn("Submit registry/", self.output("0.1.5"))
        for name in ("", "a--b", "A", "x" * 65):
            mapping.write_text(json.dumps({"defaults": {"uiIcons": {name: "note.svg"}}}))
            with self.assertRaisesRegex(ValueError, "invalid interface icon"):
                self.output("0.1.5")

    def test_template_and_panel_share_one_category_and_require_tested_host_for_registration(self):
        local = self.output()
        self.assertIn("[templates]", local)
        self.assertNotIn("Submit registry/", local)
        original = self.zip.read_bytes()
        for version in ("0.1.4", "0.1.3", "0.1.3-rc.1", "0.1.2", "unknown"):
            with self.subTest(version=version), self.assertRaises(ValueError):
                self.output(version)
        self.assertEqual(original, self.zip.read_bytes())
        submitted = self.output("1.2.3")
        registration = json.loads(submitted.split("Submit registry/author.notes.json to DEEIX-AI/plinth-registry")[1])
        self.assertEqual(registration["asset"], self.zip.name)
        self.assertEqual(registration["minPlinth"], "1.2.3")
        self.assertEqual(registration["sha256"], hashlib.sha256(original).hexdigest())
        del self.items["panels"]
        self.assertIn("[templates]", self.output())
        for key in ("example.notes", "example.actions", "example.rows"):
            self.manifest["id"] = key
            self.assertNotIn("Submit registry/", self.output("1.2.3"))

    def test_bad_declarations_never_emit_a_partial_zip(self):
        for invalid in (
            dict(templates=[]), dict(templates=[self.template] * 2),
            dict(templates=[dict(self.template, path="../note.md")]),
            dict(templates=[dict(self.template, path="README.md", command="other")]),
            dict(templates=[dict(self.template, path="LICENSE")]),
            dict(templates=[dict(self.template, title="%missing%")]),
            dict(templates=[dict(self.template, title=" ")]),
            dict(panels=[]), dict(panels=[self.panel] * 2),
            dict(panels=[dict(self.panel, actions=["external.entry"])]),
            dict(panels=[dict(self.panel, actions=["entry"] * 2)]),
            dict(panels=[dict(self.panel, title="x\nz")]),
            dict(panels=[dict(self.panel, description="x" * 241)]),
            dict(panels=[dict(self.panel, command="run")]),
            dict(localizations=[]), dict(commands=[]),
        ):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                self.manifest["contributes"] = {**self.items, **invalid}
                self.output()
            self.assertFalse(self.zip.exists())

    def test_mixed_assets_and_portable_packages(self):
        (self.folder / "icons.json").write_text('{"defaults":{"file":"absent.svg"}}')
        (self.folder / "theme.json").write_text('{"colors":[]}')
        for field, value in [("iconThemes", [dict(id="ink", label="Ink", path="icons.json")]),
                             ("themes", ["theme.json"])]:
            self.items[field] = value
            with self.subTest(field=field), self.assertRaises(ValueError):
                self.output()
            self.items.pop(field)
        self.items["iconThemes"] = [dict(id="ink", label="Ink", path="icons.json")]
        (self.folder / "absent.svg").write_text("not an SVG")
        with self.assertRaisesRegex(ValueError, "invalid SVG"):
            self.output()
        (self.folder / "icons.json").write_text('{"defaults":{"file":"note.png"}}')
        (self.folder / "note.png").write_text("not a PNG")
        with self.assertRaisesRegex(ValueError, "invalid PNG"):
            self.output()
        self.items.pop("iconThemes")
        self.manifest["platforms"] = ["mac"]
        with self.assertRaises(ValueError):
            self.output()
        self.manifest["platforms"] = ["macos"]
        (self.folder / "x?.md").write_text("bad")
        with self.assertRaises(ValueError):
            self.output()

    def test_third_language_only_and_english_fallback(self):
        (self.folder / "locales/zh-CN.json").rename(self.folder / "locales/fr-FR.json")
        (self.folder / "locales/fr-FR.json").write_text('{"insert":"Ajouter"}')
        self.assertIn("[templates]", self.output())
        (self.folder / "locales/en.json").write_text('{"insert":"Add"}')
        self.assertIn("[templates]", self.output())

    def test_reject_empty_templates_but_allow_front_matter(self):
        path = self.folder / "note.md"
        for body in ("", " \t\r\n　", "{{cursor}}", "\ufeff {{ cursor }}\n{{cursor}}"):
            with self.subTest(body=body), self.assertRaisesRegex(ValueError, "empty template.*note.md"):
                path.write_text(body, encoding="utf-8")
                self.output()
            self.assertFalse(self.zip.exists())
        for body in ("---\ntags: [test]\n---\n", "{{title}}", "{{cursor}}正文", "{{unknown}}"):
            path.write_text(body, encoding="utf-8")
            self.assertIn("[templates]", self.output())

    def test_check_template_bytes_and_localized_titles(self):
        path = self.folder / "note.md"
        for data in (b"\xff", b"x\x00", b"x" * (1024 * 1024 + 1)):
            with self.subTest(size=len(data)), self.assertRaises(ValueError):
                path.write_bytes(data)
                self.output()
        path.write_text("Good")
        (self.folder / "locales/en-US.json").write_text('{"insert":"bad\\nlabel"}')
        with self.assertRaisesRegex(ValueError, "label"):
            self.output()
        self.assertFalse(self.zip.exists())
