# Translations (Internal Maintenance)

The 12 official UI language packs live under `official/language-*/ui/main.ftl` and are maintained directly by the Plinth team (typically synced via AI and verified by automated checks) against `translations/baseline.json`.

This directory holds the public Fluent baseline (`baseline.json`) and pinned Python dependencies (`requirements.txt`) used by CI and maintainers.

## Validation & Diff Commands

```sh
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r translations/requirements.txt

# Check coverage by interface domain
.venv/bin/python scripts/translations.py --coverage

# List missing keys for a locale and domain
.venv/bin/python scripts/translations.py --locale fr-FR --missing settings

# Diff an updated baseline against HEAD
git show HEAD:translations/baseline.json > .venv/previous.json
.venv/bin/python scripts/translations.py --diff .venv/previous.json
```

See [docs/catalog.md](../docs/catalog.md#translation-baseline-synchronization) for full baseline sync and release steps.
