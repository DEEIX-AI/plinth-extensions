import shutil
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from catalog import pack
from translations import BASELINE, ROOT, changes, check_folder, check_messages, coverage_by_domain, load_baseline


class TranslationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.messages = load_baseline(BASELINE)["messages"]

    def check(self, text):
        return check_messages(text, self.messages, "main.ftl")

    def test_partial_pack_can_reference_a_translated_helper(self):
        self.assertEqual(self.check("common-save = Sichern\ncmd-save = { common-save }"),
                         {"common-save", "cmd-save"})
        self.check("""workspace-find-count = { $count ->
    [one] { $count }{ $more } occurrence
   *[other] { $count }{ $more } occurrences
    }""")

    def test_reference_only_message_needs_a_caller_in_the_same_pack(self):
        helper = """common-key-enter = { $platform ->
    [macos] ↩
   *[other] Entrée
    }"""
        with self.assertRaisesRegex(ValueError, "only displayed when referenced"):
            self.check(helper)
        self.check(helper + "\nterminal-error-position = { $index }/{ $total } · { common-key-enter } Ouvrir")

    def test_protected_and_invalid_messages_are_rejected(self):
        for value in ("plugin-confirm-install = Trust me", "settings-extensions-beta-notice = OK",
                      "workspace-unused-images-confirm = Clean", "abc-nonexistent = Test", "common-save = {", "common-save = { $unexpected }",
                      "common-save = A\ncommon-save = B", "workspace-find-count = { $count }",
                      "cmd-save = { common-save }", "common-save = { cmd-save }\ncmd-save = { common-save }",
                      "common-save = { settings-updates-found }\nsettings-updates-found = { $version }",
                      "common-save = { UNSUPPORTED() }", "# No messages"):
            with self.subTest(value=value), self.assertRaises(ValueError):
                self.check(value)

    def test_baseline_reports_only_actual_changes(self):
        before = {"keep": 1, "rename": 1, "remove": 1}
        after = {"keep": 1, "rename": 2, "add": 1}
        self.assertEqual(changes(before, after),
                         {"added": ["add"], "changed": ["rename"], "removed": ["remove"]})

    def test_domain_coverage_includes_untranslated_areas_and_uses_baseline_groups(self):
        messages = {"print-ready": {"domain": "menu"}, "menu-edit": {"domain": "menu"},
                    "cmd-save": {"domain": "commands"}, "catalog-store": {"domain": "plugins"}}
        self.assertEqual(list(coverage_by_domain(messages, {"print-ready", "cmd-save"})),
                         [("commands", 1, 1), ("menu", 1, 2), ("plugins", 0, 1)])

    def test_finder_metadata_does_not_change_the_validated_package(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp) / "language-fr-FR"
            shutil.copytree(ROOT / "official" / folder.name, folder, ignore=shutil.ignore_patterns(".DS_Store"))
            keys = check_folder(folder, self.messages)
            data = pack(folder)
            (folder / ".DS_Store").write_bytes(b"metadata")
            (folder / "ui/.DS_Store").write_bytes(b"metadata")
            self.assertEqual(check_folder(folder, self.messages), keys)
            self.assertEqual(pack(folder), data)
            (folder / "ui/unexpected.ftl").touch()
            with self.assertRaisesRegex(ValueError, "unexpected files"):
                check_folder(folder, self.messages)

    def test_metadata_name_cannot_hide_symlinks(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp)
            try:
                (folder / ".DS_Store").symlink_to("plugin.json")
            except OSError as error:
                self.skipTest(str(error))
            with self.assertRaisesRegex(ValueError, "symlink"):
                pack(folder)
