# Quickstart: Build & Publish a Plinth Extension

English · [简体中文](zh-CN/quickstart.md)

This guide covers building, validating, and submitting a theme, style overlay, file icon theme, or UI language pack to the Plinth catalog **without cloning Plinth or installing Rust**. Find the plugin and theme schemas under [schemas/](../schemas/).

## 1. Pick a starting template

| What you want to build | Starting template | Key files |
| --- | --- | --- |
| Theme extension (recommended for publishing) | [examples/plugins/warm-paper](../examples/plugins/warm-paper) | `plugin.json`, `theme.toml`, `README.md`, `LICENSE` |
| Standalone local theme (Appearance import only) | [examples/themes/plinth.ash](../examples/themes/plinth.ash) | `theme.toml`, optional `cover.webp` & `fonts/` |
| JSONC theme extension | [examples/plugins/notebook](../examples/plugins/notebook) | `plugin.json`, `lake.json`, `README.md`, `LICENSE` |
| Interface language pack | [official/language-fr-FR](../official/language-fr-FR) | `plugin.json`, `ui/main.ftl`, `README.md`, `LICENSE` |

## 2. Create your theme extension

Copy `examples/plugins/warm-paper/` to your own repository (for example `my-theme/`), and change `id` and `name` to a unique value such as `yourname.quiet-night` (the `plinth.*` prefix is reserved).

```text
my-theme/
├── plugin.json     # Extension manifest (uses schemas/plugin.schema.json)
├── theme.toml      # Colors & typography (uses schemas/theme-v1.schema.json)
├── README.md       # Short description, preview note, and supported modes
└── LICENSE         # License text (preserve upstream palette/font licenses)
```

- Single-mode themes use `color_scheme = "light"` or `"dark"` with a top-level `[palette]`.
- Adaptive themes use `color_scheme = "auto"` with `[light.palette]` and `[dark.palette]` (do **not** define a top-level `[palette]`).
- `[typography].paragraph_gap` is in `em` (`0.3`–`2.5`).
- See [themes.md](zh-CN/themes.md) and [theme-v1.schema.json](../schemas/theme-v1.schema.json) for full fields (`chrome`, `syntax`, `elements`, `backdrop`, `colorways`, `rhythms`, `fonts`).

## 3. Validate and pack (no Rust required)

Using Python 3.11+ inside a checkout of this repository:

```sh
python3 scripts/check.py /path/to/my-theme --pack /path/to/my-theme.zip
```

This checks archive safety, strict JSON, `README` and `LICENSE`, resource-only policy, referenced files, and core `theme.toml` v1 fields, writes a reproducible ZIP, prints its SHA-256 digest, and prints a starter `registry/<id>.json` snippet.

To test locally in Plinth desktop: open **Settings → Extensions**, click **Install Manually…**, choose `my-theme.zip`, then pick the theme under **Settings → Appearance**.

> If you also have a Plinth source checkout, `cargo xtask theme check /path/to/my-theme --json` performs full WCAG contrast ratio diagnostics and `cargo xtask theme-preview` renders a sample image.

## 4. Publish to the catalog

1. Push your extension to a public GitHub repository.
2. Create a GitHub Release tagged `v1.0.0` and attach `my-theme.zip`.
3. Open a pull request in [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) adding only `registry/<id>.json`. Follow [registration.schema.json](https://github.com/DEEIX-AI/plinth-registry/blob/main/schemas/registration.schema.json).
4. Leave `index.json` to GitHub Actions. It updates the index after review and merge.

Send updates and withdrawals to [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) as well.
