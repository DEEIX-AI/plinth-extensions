# Contributing

Submit, update, or withdraw independently maintained extensions for the Plinth catalog.

See [Quickstart](docs/quickstart.md) ([中文](docs/zh-CN/quickstart.md)), [Catalog Spec](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)), and [registration.schema.json](schemas/registration.schema.json) for full constraints and review policy.

## Submit an Extension

1. Pick a unique ID such as `writer.paper`. The `plinth.*` prefix is reserved for official packages. Place a strict JSON manifest named `plugin.json` at the package root. See [examples/plugins/warm-paper](examples/plugins/warm-paper) or [examples/plugins/notebook](examples/plugins/notebook) for reference layouts.
2. Validate, pack, and test the `.zip` locally (Python 3.11+, no Rust required). Include a `README.md` and `LICENSE`, and never include secrets, personal data, or unrelated files.
3. Publish the `.zip` as an asset on a GitHub Release in your public repository.
4. Fork this repository and open a pull request containing **only** `registry/<id>.json`. Replace the example values with real release metadata and explain any requested permissions. Do not edit `index.json`.

```sh
# Zero-Rust check and reproducible pack (from plinth-extensions)
python3 scripts/check.py /path/to/paper --pack paper.zip

# Optional: full runtime / contrast check (from a Plinth source checkout)
cargo xtask plugin check paper
cargo xtask theme check paper --json

# Publish to GitHub Release
gh release create v1.0.0 paper.zip --repo OWNER/REPO --title "Paper 1.0.0" --generate-notes
```

## registry/writer.paper.json

```json
{
  "id": "writer.paper",
  "version": "1.0.0",
  "repository": "OWNER/REPO",
  "tag": "v1.0.0",
  "asset": "paper.zip",
  "sha256": "REPLACE_WITH_64_LOWERCASE_HEX_DIGITS",
  "minPlinth": "0.1.0-beta.5",
  "summary": {
    "en": "Paper icons for Markdown files.",
    "zh": "为 Markdown 文档提供纸张图标。"
  }
}
```

The catalog derives categories and requested permissions from the ZIP manifest. The host checks `minPlinth` independently from the manifest's Winc compatibility field. Add the optional [`plinth-plugin` topic](https://github.com/topics/plinth-plugin) on GitHub to aid discovery (it does not grant catalog listing).

## Update or Withdraw

- **Update**: Increment the three-part SemVer `version`, attach the new ZIP to a new GitHub Release (never overwrite a released asset), and open a PR updating `registry/<id>.json`.
- **Withdraw**: Open a PR removing `registry/<id>.json`. Removing a listing stops discovery and updates without uninstalling local copies.

## Requirements & Review Policy

- Maximum size is 20 MiB unpacked (40 MiB compressed) and 4,096 entries; no symlinks or hidden files.
- Language packs must not request process permissions.
- Extensions with `process` permissions must only invoke user-installed local tools using structured `args` (no shell string interpolation or reserved host env overrides) and must disclose required tools, OS support, and licenses.
- Changing an existing extension's `repository` requires explicit maintainer review and confirmation from the original repository maintainer.

## Maintainers

See the maintainer operations and release runbook in [docs/catalog.md](docs/catalog.md#maintainer-operations-and-release-runbook).
