# Official extension releases

Each [package](../plugins/) carries a `listing.json` with both summaries and the minimum host. [Release records](../releases/) describe published ZIPs verified by downloading the assets again. The desktop reads [plinth-registry](https://github.com/DEEIX-AI/plinth-registry).

- Bump the version for changed bytes. Keep release records generated and published assets immutable.
- Ordinary merges publish eligible resource changes after validation against the latest stable desktop. Language updates follow verified stable tags.
- The registry reads one commit of records hourly and verifies changed assets. A failed download keeps the previous catalog intact. Fix the cause and retry the corresponding workflow.

## Package and archive constraints

Every official release ZIP must satisfy the checks in `scripts/catalog.py`:

- Archive size at most 40 MiB compressed and 20 MiB unpacked; at most 4,096 entries.
- `plugin.json` at the archive root, strict JSON (no duplicate keys, comments, or trailing commas), at most 256 KiB.
- Only `STORED` or `DEFLATED` unencrypted entries; valid CRC integrity.
- No symbolic links, hidden files (leading `.`), empty path segments, backslashes, colons, trailing spaces or dots, or case-insensitive path collisions.
- Official builds normalize ZIP timestamps and permissions so release SHA-256 digests are reproducible.

Package layout by contribution type:

| Type | Required layout and notes |
| --- | --- |
| Official language packs (`localizations`) | `plugins/language-<BCP47>/` contains strictly `plugin.json`, `listing.json`, and `ui/main.ftl`. ID must be `plinth.locale-<tag_lower>` with a single `localizations` contribution and no permissions. |
| Themes (`themes`, `styleOverlays`) | Include `theme.toml` (or JSONC theme / overlay TOML), `README.md`, and `LICENSE` (preserving upstream palette/font licenses). `cover.webp` is recommended. Six plain RGB hex colors (`frame`, `card`, `text`, `text_muted`/`textMuted`, `accent`, `selection`) automatically produce `themePreview`. |
| Icon themes (`iconThemes`) | Include `README.md`, `LICENSE`, icon mapping JSON, and all referenced PNG/SVG assets inside the package. |

`plugins/<folder>/listing.json` is excluded from the packaged ZIP.

## Identity, versioning, and compatibility

- Extension IDs must match `^[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+$` and be at most 80 characters.
- The `plinth.*` prefix and the repository `DEEIX-AI/plinth-extensions` are reserved for official packages.
- Official extensions other than language packs use strict three-part SemVer (`MAJOR.MINOR.PATCH`). Every change to packaged bytes requires incrementing the version. Never roll back a version or overwrite a published GitHub Release asset.
- `minPlinth` (default `0.1.0-beta.5`) declares the minimum compatible Plinth release. For templates and panels, set `minPlinth` explicitly to a tested release at or above 0.1.5 that supports these features.
- For interface icons, set `--min-plinth` to a tested release at or above 0.1.5. For example, add `"uiIcons": { "search": "search.svg" }` inside `defaults`, `light` or `dark` and include the SVG next to the mapping file. File-only packs keep their existing compatibility.
- Catalog index supports at most 1,000 extensions with unique IDs. Categories are derived automatically from `contributes`: `themes` / `styleOverlays` → `themes`, `iconThemes` → `icons`, `localizations` → `languages`, `templates` / `panels` → `templates`.

## Security and resource-only policy

Plinth extensions are strictly **declarative resource packages** (`themes`, `styleOverlays`, `iconThemes`, `localizations`, `templates`, `panels`):

1. **No executable code or process permissions.** Packages that declare commands, tools, snippets, or non-empty `permissions` are rejected by both the catalog and the desktop app.
2. **Standalone language packs.** A package with `localizations` must declare exactly one locale and no other contribution types.
3. **No secrets or personal data.** Never include tokens, keys, or private files, and preserve all upstream palette, icon, and font licenses in `LICENSE`.

Passing automated checks (`catalog.py`, `translations.py`, `unittest`) verifies structure and digests only. It does not establish license validity.

### Translation baseline synchronization

When Plinth adds, removes, or changes built-in Fluent messages or variable lists:

```sh
export EXT=../plinth-extensions
cargo run --locked -p plinth-i18n --example translation-baseline -- "$EXT/translations/baseline.json"
```

1. Diff the new `translations/baseline.json` against the previous revision:

```sh
git show HEAD:translations/baseline.json > .venv/previous.json
.venv/bin/python scripts/translations.py --diff .venv/previous.json
```

2. Check for variable changes and host-only key changes — update assertions in `scripts/test_translations.py` when a key moves between host-only and public.
3. Update the translations and verify zero unknown keys and zero variable mismatches against the built-in `en-US` catalog.
4. Starting with Plinth `0.1.3`, keep every official language pack ID unchanged. Run `python3 scripts/language_release.py v0.1.6` with the target stable tag. This sets every manifest version, the baseline version and each listing’s `minPlinth` to the same desktop release.
5. Merge the translations before desktop publication. Ordinary merges retain the last published language entries. Plinth dispatches Catalog with `release_tag` after verification. An hourly check also picks up a missing latest stable release. When the public messages match, the workflow can advance the versions itself. Changes to text or arguments stop publication until the baseline and translations are ready.
6. For a translation-only fix on the current release, run `python3 scripts/language_release.py v0.1.6 --revision 1` to produce `0.1.6+rev.1`. Increment the revision for later fixes. Merge and run Catalog on `main` with the same published tag. Retry a failed release the same way. The workflow checks ZIP hashes before writing release records.

The catalog keeps one row per ID. `languageHistory` holds the latest version and SHA-256 for each previous stable desktop since 0.1.3. Plinth selects its exact release, including when installing for the first time. Older clients retain installed packs and can use historical ZIPs. Direct ZIP installation bypasses catalog selection.
