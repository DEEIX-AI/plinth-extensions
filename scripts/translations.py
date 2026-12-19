"""Check official Fluent translations or prepare a small translation task."""
import argparse
from collections import Counter
from pathlib import Path

from fluent.syntax import FluentParser, ast

from catalog import package_files, read_json, require

ROOT = Path(__file__).resolve().parents[1]
BASELINE = ROOT / "translations/baseline.json"


def walk(node):
    """Visit variables and references even inside selector branches and nested placeables."""
    if isinstance(node, ast.BaseNode):
        yield node
        for key, value in vars(node).items():
            if key != "span":
                yield from walk(value)
    elif isinstance(node, list):
        for item in node:
            yield from walk(item)


def check_messages(source, baseline, filename):
    entries = FluentParser().parse(source).body
    refs = {}
    for msg in entries:
        if isinstance(msg, ast.BaseComment):
            continue
        line = source.count("\n", 0, msg.span.start) + 1
        location = f"{filename}:{line}"
        if isinstance(msg, ast.Junk):
            raise ValueError(f"{location}: {msg.annotations[0].message}")
        require(isinstance(msg, ast.Message) and msg.value and not msg.attributes,
                f"{location}: expected a message with a value")
        key = msg.id.name
        location += f": {key}"
        require(key not in refs, f"{location}: duplicate message")
        require(key in baseline, f"{location}: unknown or host-only message")
        variables, references = set(), set()
        for node in walk(msg.value):
            if isinstance(node, ast.VariableReference):
                variables.add(node.id.name)
            if isinstance(node, ast.MessageReference):
                require(not node.attribute, f"{location}: unsupported attribute reference")
                references.add(node.id.name)
            if isinstance(node, (ast.TermReference, ast.FunctionReference)):
                raise ValueError(f"{location}: unsupported Fluent call")
        expected = baseline[key]["args"]
        require(sorted(variables) == expected,
                f"{location}: expected variables {expected}, got {sorted(variables)}")
        refs[key] = references

    require(refs, f"{filename}: no messages")
    done = set()

    def visit(key, stack):
        if key in done:
            return
        require(key not in stack, f"{filename}: circular reference to {key}")
        require(len(stack) < 80, f"{filename}: too many nested references")
        for ref in refs[key]:
            require(ref in refs, f"{filename}: {key} requires {ref} in the same pack")
            # Plinth supplies $platform automatically for every message.
            require(set(baseline[ref]["args"]) <= set(baseline[key]["args"]) | {"platform"},
                    f"{filename}: {key} cannot supply variables required by {ref}")
            visit(ref, stack | {key})
        done.add(key)

    referenced = set().union(*refs.values())
    for key in refs:
        visit(key, set())
        require(not baseline[key].get("referenceOnly") or key in referenced,
                f"{filename}: {key} is only displayed when referenced by another message")
    return set(refs)


def load_baseline(path):
    source = read_json(path.read_bytes())
    require(source["schema"] == 1, "unsupported translation baseline")
    messages = source["messages"]
    require(0 < len(messages) <= source["hostTotal"], "invalid baseline size")
    for lang in ("en-US", "zh-CN"):
        lines = [f"{key} = {row[lang]}" for key, row in messages.items()]
        keys = check_messages("\n".join(lines), messages, f"{path.name}/{lang}")
        require(keys == messages.keys(), f"incomplete {lang} baseline")
    return source


def check_folder(folder, messages):
    paths = {f.relative_to(folder).as_posix() for f in package_files(folder)}
    require(paths == {"plugin.json", "listing.json", "ui/main.ftl"}, f"{folder.name}: unexpected files")
    path = folder / "ui/main.ftl"
    tag = folder.name.removeprefix("language-")
    manifest = read_json((folder / "plugin.json").read_bytes())
    require(manifest["id"] == "plinth.locale-" + tag.lower()
            and not manifest.get("permissions") and manifest["contributes"] == {
                "localizations": [{"locale": tag, "name": manifest["name"], "dir": "ui"}]},
            f"{folder.name}: invalid language pack identity or contribution")
    return check_messages(path.read_text(encoding="utf-8"), messages, path)


def changes(previous, current):
    return {
        "added": sorted(current.keys() - previous.keys()),
        "changed": sorted(k for k in previous.keys() & current.keys() if previous[k] != current[k]),
        "removed": sorted(previous.keys() - current.keys()),
    }


def coverage_by_domain(messages, translated):
    totals = Counter(row["domain"] for row in messages.values())
    counts = Counter(messages[key]["domain"] for key in translated)
    for domain in sorted(totals):
        yield domain, counts[domain], totals[domain]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--locale", help="one official language, e.g. fr-FR")
    report = parser.add_mutually_exclusive_group()
    report.add_argument("--coverage", action="store_true", help="show coverage by interface area")
    report.add_argument("--missing", metavar="DOMAIN", help="print untranslated messages in a domain")
    report.add_argument("--diff", type=Path, help="compare against a previous baseline.json")
    args = parser.parse_args()
    try:
        data = load_baseline(BASELINE)
        messages = data["messages"]
        if args.diff:
            before = load_baseline(args.diff)["messages"]
            for category, keys in changes(before, messages).items():
                print(category, len(keys), *keys)
            return
        if args.missing:
            require(args.locale, "--missing requires --locale")
            domains = sorted({row["domain"] for row in messages.values()})
            require(args.missing in domains, "choose a domain from " + ", ".join(domains))
        folders = sorted((ROOT / "official").glob("language-*"))
        if args.locale:
            folders = [p for p in folders if p.name == "language-" + args.locale]
        require(folders, "no matching official language packs")
        for folder in folders:
            translated = check_folder(folder, messages)
            print(f"# {folder.name} · Plinth {data['plinth']} · {len(translated)}/{len(messages)} public messages")
            if args.coverage:
                for domain, count, total in coverage_by_domain(messages, translated):
                    print(f"  {domain:12} {count:4}/{total:<4}  {total - count:4} missing")
            if args.missing:
                for key, row in messages.items():
                    if key not in translated and row["domain"] == args.missing:
                        print("\n#", key, *("$" + var for var in row["args"]))
                        if row.get("referenceOnly"):
                            print("# Translate with a message that references this ID.")
                        for lang in ("en-US", "zh-CN"):
                            print(f"# {lang} " + row[lang].replace("\n", "\n#   "))
    except (OSError, ValueError, TypeError, KeyError, RecursionError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
