import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest import mock

import catalog
from language_release import align, pending_release, verify_release
from test_schemas import check_value, load_schema


def pack(version="0.1.3", key="plinth.locale-fr-fr"):
    tag = catalog.language_tag(key, version)
    return dict(id=key, name="Français", version=version, official=True, categories=["languages"],
                repository=catalog.REPO, tag=tag, asset=tag + ".zip", sha256="a" * 64,
                summary={"en": "French", "zh": "法语"}, minPlinth=version.split("+")[0],
                permissions=[])


class ReleaseTests(unittest.TestCase):
    @mock.patch("catalog.published_rows")
    def test_only_four_published_series_can_reset_once(self, published):
        for key in catalog.LEGACY_LANGUAGES:
            for v in ("0.3.0", "0.3.1", "0.3.2"):
                previous = pack(v, key)
                previous["tag"] = f"{key}-v{v}"
                published.return_value = {key: previous}
                row = pack(key=key)
                catalog.validate([row])
                self.assertEqual(row["languageHistory"], [])
                previous["languageHistory"] = []
                with self.assertRaisesRegex(ValueError, "rollback"):
                    catalog.validate([row])
        for key, version in (("plinth.locale-it-it", "0.3.2"), ("plinth.locale-de-de", "0.3.3")):
            previous = pack(version, key)
            previous["tag"] = f"{key}-v{version}"
            published.return_value = {key: previous}
            with self.assertRaisesRegex(ValueError, "rollback"):
                catalog.validate([pack(key=key)])

    @mock.patch("catalog.published_rows")
    def test_latest_revision_retained_for_each_previous_host(self, published):
        published.return_value = {}
        for version in ("0.1.3", "0.1.3+rev.9", "0.1.3+rev.10", "0.1.4", "0.3.2"):
            row = pack(version)
            catalog.validate([row])
            published.return_value = {row["id"]: row}
        self.assertEqual([old["version"] for old in row["languageHistory"]], ["0.1.3+rev.10", "0.1.4"])
        self.assertEqual(row["tag"], "plinth.locale-fr-fr-plinth-v0.3.2")
        check_value({"schema": 1, "extensions": [row]}, load_schema("index.schema.json"))
        with self.assertRaisesRegex(ValueError, "increment"):
            catalog.validate([dict(row, sha256="b" * 64)])

    @mock.patch("catalog.published_rows")
    def test_ordinary_publish_keeps_verified_packs(self, published):
        old, new = pack(), pack("0.1.4")
        published.return_value = {old["id"]: old}
        theme = dict(id="plinth.paper", official=True, categories=["themes"])
        self.assertEqual(catalog.publication([new, theme], ""), [old])
        self.assertEqual(catalog.publication([new, theme], "v0.1.4"), [new])
        with self.assertRaises(ValueError):
            catalog.publication([new], "v0.1.3")
        with self.assertRaises(ValueError):
            catalog.publication([pack("0.1.4", "plinth.locale-it-it")], "v0.1.4")

    @mock.patch("catalog.published_rows")
    def test_unapproved_language_cannot_be_carried_forward(self, published):
        previous = pack(key="plinth.writer.questions")
        published.return_value = {previous["id"]: previous}
        with self.assertRaisesRegex(ValueError, "unapproved"):
            catalog.publication([pack()], "")

    @mock.patch("language_release.subprocess.check_output")
    def test_only_published_stable_tags(self, api):
        for tag in ("v0.1.3-beta.1", "0.1.3", "v0.1.3/other"):
            with self.assertRaises(ValueError):
                verify_release(tag)
        api.assert_not_called()
        release = dict(tag_name="v0.1.3", published_at="today", draft=False, prerelease=False)
        for override in (dict(draft=True), dict(prerelease=True), dict(published_at=None), dict(tag_name="v0.1.4")):
            api.return_value = json.dumps({**release, **override})
            with self.assertRaises(ValueError):
                verify_release("v0.1.3")
        api.return_value = json.dumps(release)
        verify_release("v0.1.3")

    @mock.patch("language_release.published_rows")
    @mock.patch("language_release.subprocess.check_output")
    def test_fallback_only_syncs_a_missing_stable_release(self, api, published):
        published.return_value = {"old": pack("0.3.2")}
        for version, expected in [("0.1.2", ""), ("0.1.3", "v0.1.3")]:
            api.return_value = json.dumps(dict(tag_name=f"v{version}", draft=False, prerelease=False))
            self.assertEqual(pending_release(), expected)
        published.return_value = {"current": dict(pack("0.1.3+rev.2"), languageHistory=[])}
        self.assertEqual(pending_release(), "")
        api.return_value = json.dumps(dict(tag_name="v0.1.4", draft=False, prerelease=False))
        self.assertEqual(pending_release(), "v0.1.4")

    def test_align_matches_export_and_preserves_same_host_revisions(self):
        from contextlib import chdir
        with TemporaryDirectory() as tmp, chdir(tmp):
            folder = Path("official/language-fr-FR")
            folder.mkdir(parents=True)
            manifest = folder / "plugin.json"
            listing = folder / "listing.json"
            manifest.write_text('{"version":"0.1.3"}')
            listing.write_text('{"minPlinth":"0.1.3"}')
            baseline = Path("translations/baseline.json")
            baseline.parent.mkdir()
            baseline.write_text('{"plinth":"0.1.3","messages":{}}')
            export = Path("host.json")
            export.write_text('{"plinth":"0.1.4","messages":{"changed":{}}}')
            with self.assertRaisesRegex(ValueError, "messages changed"):
                align("v0.1.4", export)
            self.assertEqual(json.loads(manifest.read_text())["version"], "0.1.3")
            export.write_text('{"plinth":"0.1.4","messages":{}}')
            align("v0.1.4", export)
            self.assertEqual(json.loads(listing.read_text())["minPlinth"], "0.1.4")
            self.assertEqual(json.loads(manifest.read_text())["version"], "0.1.4")
            align("v0.1.4", revision=1)
            align("v0.1.4", export)
            self.assertEqual(json.loads(manifest.read_text())["version"], "0.1.4+rev.1")
            with self.assertRaises(ValueError):
                align("v0.1.3")
