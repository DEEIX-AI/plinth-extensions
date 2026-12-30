# Plinth Extensions

English · [简体中文](README.zh-CN.md)

Official extensions, translations and author tools for [Plinth](https://github.com/DEEIX-AI/plinth). [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) maintains the extension catalog.

## Official Extensions

- **Language Packs**: 12 official UI language packs (`ja`, `ko`, `zh-TW`, `de`, `fr`, `es`, `pt-BR`, `it`, `nl`, `pl`, `sv`, `hi`) in [`official/`](official/) — Simplified Chinese and English are built in.

**0.1.4 preview** · [Markdown Callouts](official/callouts) is an optional template package. F1 and the native right sidebar insert five kinds of callout markers. Plinth itself renders the blocks. Version 0.1.3 cannot load this package. Until release, [test locally](docs/quickstart.md) with a compatible development build.

## Install

In Plinth desktop, resource extensions are enabled by default:
- Switch or install UI languages in **Settings → General → Display Language** (missing keys fall back to English).
- Browse and install themes or file icon packs from **Settings → Appearance** or **Settings → Extensions**, or choose **Install Manually** for a downloaded `.zip`.

Extensions provide declarative resources only and cannot launch local programs.

Report Plinth app issues in [DEEIX-AI/plinth](https://github.com/DEEIX-AI/plinth). Report issues with community extensions in their respective author repositories.

## Build & Submit

See the [quickstart](docs/quickstart.md) to test writing templates and native right sidebar panels. Examples are for local development only. Publish your own content under your own ID.

1. Start from a template: [examples/plugins/warm-paper](examples/plugins/warm-paper) (`theme.toml`) or [examples/plugins/notebook](examples/plugins/notebook) (JSONC theme).
2. Validate and pack locally with Python 3.11+ (no Rust required):
   ```sh
   python3 scripts/check.py path/to/your-extension --pack your-extension.zip
   ```
3. Publish the `.zip` as a GitHub Release asset in your public repository.
4. Submit `registry/<id>.json` to [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry).

[Quickstart](docs/quickstart.md) · [Official releases](docs/catalog.md) · [JSON Schemas](schemas/) · [Releases](https://github.com/DEEIX-AI/plinth-extensions/releases)

## Repository Layout

| Path | Description |
| --- | --- |
| `official/` | Official extensions maintained and published from this repository |
| `registry/` | Link to the community registry |
| `examples/` | Reference themes and plugins (excluded from the catalog) |
| `schemas/` | JSON Schemas for manifests, themes, official listings and the release index |
| `docs/` | Quickstart guides, catalog spec, and authoring docs |

CI generates [index.json](index.json) after verifying official releases. Older Plinth clients and the registry read this file. Keep it unchanged in pull requests.
