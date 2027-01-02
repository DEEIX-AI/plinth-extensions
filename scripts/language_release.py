"""Align official manifests with a stable Plinth translation export."""
import argparse
import json
from pathlib import Path
import subprocess

from catalog import VERSION, matches, official_language, pack_version, published_rows, read_json, require


def pending_release():
    latest = read_json(subprocess.check_output(["gh", "api", "repos/DEEIX-AI/plinth/releases/latest"]))
    tag = matches("v" + VERSION, latest["tag_name"])
    version = pack_version(tag[1:])
    if version < (0, 1, 3, 0) or latest["draft"] or latest["prerelease"]:
        return ""
    for row in published_rows().values():
        if official_language(row) and "languageHistory" in row and pack_version(row["minPlinth"]) >= version:
            return ""
    return tag


def verify_release(tag):
    matches("v" + VERSION, tag)
    release = read_json(subprocess.check_output(
        ["gh", "api", f"repos/DEEIX-AI/plinth/releases/tags/{tag}"]))
    require(release["tag_name"] == tag and release["published_at"]
            and not release["draft"] and not release["prerelease"],
            "expected a published stable Plinth release")


def align(tag, exported=None, revision=None):
    target = matches("v" + VERSION, tag)[1:]
    target_version = pack_version(target)
    require(target_version >= (0, 1, 3, 0), "unsupported Plinth release")
    baseline = Path("translations/baseline.json")
    data = read_json(baseline.read_bytes())
    require(pack_version(data["plinth"]) <= target_version, "cannot roll back the baseline")
    data["plinth"] = target
    if exported:
        require(data == read_json(exported.read_bytes()),
                "Plinth messages changed: update the baseline and translations first")
    updates = {baseline: data}
    for folder in sorted(Path("plugins").glob("language-*")):
        manifest = folder / "plugin.json"
        listing = folder / "listing.json"
        plugin = read_json(manifest.read_bytes())
        meta = read_json(listing.read_bytes())
        current = pack_version(plugin["version"])
        require(current[:3] <= target_version[:3], "cannot roll back a language pack")
        if current[:3] != target_version[:3] or revision is not None:
            new = target if revision is None else f"{target}+rev.{revision}"
            require(pack_version(new) >= current, "cannot roll back a translation revision")
            plugin["version"] = new
        meta["minPlinth"] = target
        updates.update({manifest: plugin, listing: meta})
    require(len(updates) > 1, "missing official packs")
    for path, value in updates.items():
        path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tag")
    parser.add_argument("--verify-release", action="store_true", help="verify a stable tag without changing language files")
    parser.add_argument("--exported", type=Path, help="baseline from the tagged Plinth checkout")
    parser.add_argument("--revision", type=int, help="translation-only revision for the same release")
    args = parser.parse_args(argv)
    if args.verify_release:
        if args.exported or args.revision is not None:
            parser.error("--verify-release cannot update translations")
        verify_release(args.tag)
        return
    align(args.tag, args.exported, args.revision)


if __name__ == "__main__":
    main()
