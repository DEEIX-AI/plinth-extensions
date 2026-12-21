# Plinth Extension Catalog Specification

English · [简体中文](zh-CN/catalog.md)

This document defines the package, security, lifecycle, and maintainer rules for the `plinth-extensions` catalog. For manifest authoring details, see the [quickstart](quickstart.md), [plugin guide](zh-CN/plugins.md), [theme guide](zh-CN/themes.md), and the synced [plugin schema](../schemas/plugin.schema.json) and [theme schema](../schemas/theme-v1.schema.json).

## Repository layout and schemas

| Path | Purpose |
| --- | --- |
| `official/` | Official Plinth packages built and published from this repository |
| `registry/` | Community registration files (`<id>.json`) pointing to public GitHub Releases |
| `schemas/` | Draft 2020-12 JSON Schemas for catalog metadata and the generated index |
| `translations/` | Public Fluent message baseline (`baseline.json`) and validation dependencies |
| `examples/` | Editable reference themes and plugins (excluded from the catalog) |
| `index.json` | Generated machine-readable catalog index — never edit manually |

Catalog schemas:

- [registration.schema.json](../schemas/registration.schema.json) — community submissions at `registry/<id>.json`
- [listing.schema.json](../schemas/listing.schema.json) — official catalog metadata at `official/<folder>/listing.json`
- [index.schema.json](../schemas/index.schema.json) — published `index.json`
- [plugin.schema.json](../schemas/plugin.schema.json) — `plugin.json` manifest (synced from `DEEIX-AI/plinth`)
- [theme-v1.schema.json](../schemas/theme-v1.schema.json) — `theme.toml` v1 manifest (synced from `DEEIX-AI/plinth`)

## Package and archive constraints

Every official and community release ZIP must satisfy the checks in `scripts/catalog.py`:

- Archive size at most 40 MiB compressed and 20 MiB unpacked; at most 4,096 entries.
- `plugin.json` at the archive root, strict JSON (no duplicate keys, comments, or trailing commas), at most 256 KiB.
- Only `STORED` or `DEFLATED` unencrypted entries; valid CRC integrity.
- No symbolic links, hidden files (leading `.`), empty path segments, backslashes, colons, trailing spaces or dots, or case-insensitive path collisions.
- Official builds normalize ZIP timestamps and permissions so release SHA-256 digests are reproducible.

Package layout by contribution type:

| Type | Required layout and notes |
| --- | --- |
| Official language packs (`localizations`) | `official/language-<BCP47>/` contains strictly `plugin.json`, `listing.json`, and `ui/main.ftl`. ID must be `plinth.locale-<tag_lower>` with a single `localizations` contribution and zero `permissions`. |
| Themes (`themes`) | Include `theme.toml` (or JSON theme), `README.md`, and `LICENSE` (preserving upstream palette/font licenses). `cover.webp` is recommended. Six plain RGB hex colors (`frame`, `card`, `text`, `text_muted`/`textMuted`, `accent`, `selection`) automatically produce `themePreview`. |
| Icons, snippets, and tools | Include `README.md` (documenting usage and any external programs/OS requirements), `LICENSE`, and all referenced assets inside the package. |

`official/<folder>/listing.json` is excluded from the packaged ZIP.

## Identity, versioning, and compatibility

- Extension IDs must match `^[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+$` and be at most 80 characters.
- The `plinth.*` prefix and the repository `DEEIX-AI/plinth-extensions` are reserved for official packages.
- Community registration filenames must match `<id>.json`. The ZIP manifest `id` and `version` must match the registration metadata and SHA-256 digest.
- Versions use strict three-part SemVer (`MAJOR.MINOR.PATCH`). Every change to packaged bytes requires incrementing the version. Never roll back a version or overwrite a published GitHub Release asset.
- `minPlinth` (default `0.1.0-beta.5`) declares the minimum compatible Plinth release and is checked independently from `plugin.json`’s `winc` compatibility range.
- Catalog index supports at most 1,000 extensions with unique IDs. Categories are derived automatically from `contributes`: `themes`, `iconThemes` → `icons`, `localizations` → `languages`, `snippets` → `writing`, `commands`/`formatters` → `tools`.

## Security and permission review policy

Plinth distinguishes between two extension trust levels:

- **L0 resource packages** (`themes`, `iconThemes`, `localizations`, `snippets`): declare no `process` permissions. Resource-only builds reject the entire package if it also declares commands, extra capabilities, or process permissions.
- **L1 process extensions** (`commands`, `formatters`, or any package with `permissions: [{ "kind": "process", ... }]`): require explicit user enablement and per-run confirmation in experimental builds.

Review requirements:

1. **Language packs must never request process permissions.**
2. **No silent downloads or installs.** Extensions must invoke only local tools already installed by the user and must not download executables or remote scripts during installation or execution.
3. **No shell interpolation of untrusted variables.** Do not interpolate document/path/input variables into `sh`, `bash`, `zsh`, `powershell`, or `pwsh` `-c`/`-Command` strings; pass arguments as structured `args` arrays.
4. **No reserved host environment overrides.** Do not override Plinth/Winc-reserved environment variables.
5. **Minimum permissions and transparent disclosure.** Request only the exact permissions needed, never include secrets, tokens, or personal data, and document all required external tools, licenses, and supported platforms in both `README.md` and the submission PR.

Passing automated checks (`catalog.py`, `translations.py`, `unittest`) verifies structure and digests only. It does not establish security or license validity.

## Lifecycle and governance

- **Submit**: Community authors fork this repository and open a PR adding only `registry/<id>.json`. Do not edit `index.json`.
- **Update**: Increment `version`, publish a new release asset, and submit a PR updating `registry/<id>.json`.
- **Withdraw**: Remove `registry/<id>.json` via PR with a brief reason. Removing a catalog listing stops new discovery and updates but does not uninstall local copies.
- **Deprecate / replace**: Document the deprecation and recommended replacement in the extension’s `README.md` and GitHub Release notes before or alongside withdrawal.
- **Emergency delisting / security block**: Maintainers may immediately remove a listing that distributes malware, violates license terms, compromises user data, or breaks host safety, linking the issue or PR decision.
- **Repository rename or ownership transfer**: `scripts/catalog.py` rejects changes to an existing extension’s `repository` field by default. Legitimate transfers require public confirmation from the original repository maintainer and explicit review by a catalog maintainer before updating the baseline.

## Maintainer operations and release runbook

### Official packages

1. Edit files under `official/<folder>/`, keep `listing.json` concise in both `en` and `zh` (1–240 printable characters), and increment `plugin.json`’s `version` whenever packaged bytes change.
2. Run local checks:

```sh
.venv/bin/python scripts/translations.py --coverage
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```

3. Inspect `dist/index.json` locally. Never commit `index.json` in a PR — CI rejects PRs that modify it.
4. After merge to `main`, `.github/workflows/catalog.yml` runs `validate` and `publish`, uploads missing versioned ZIPs to GitHub Releases, verifies every published SHA-256, and commits the refreshed `index.json`.
5. If `publish` hits a transient 404 right after creating a GitHub Release asset (CDN propagation delay), rerun the failed job in GitHub Actions — `publish()` is idempotent and verifies every digest.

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

2. Check for variable changes (for example removed `$platform` parameters) and host-only key changes — update assertions in `scripts/test_translations.py` when a key moves between host-only and public.
3. Update all affected official language packs, bump their versions, and verify 0 unknown keys and 0 variable mismatches against Plinth’s built-in `en-US` catalog before merging.
