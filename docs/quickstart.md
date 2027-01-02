# Quickstart: Build & Publish a Plinth Extension

English · [简体中文](zh-CN/quickstart.md)

This guide covers building, validating, and submitting a theme, style overlay, file icon theme, writing template, sidebar panel, or UI language pack to the Plinth catalog **without cloning Plinth or installing Rust**. Find the plugin and theme schemas under [schemas/](../schemas/).

## 1. Pick a starting template

| What you want to build | Starting template | Key files |
| --- | --- | --- |
| Theme extension (recommended for publishing) | [examples/plugins/warm-paper](../examples/plugins/warm-paper) | `plugin.json`, `theme.toml`, `README.md`, `LICENSE` |
| Standalone local theme (Appearance import only) | [examples/themes/plinth.ash](../examples/themes/plinth.ash) | `theme.toml`, optional `cover.webp` & `fonts/` |
| JSONC theme extension | [examples/plugins/notebook](../examples/plugins/notebook) | Development only. Copy `plugin.json` and `lake.json`, change the ID, then add your own README and license before validation. |
| Interface language pack | [official/language-fr-FR](../official/language-fr-FR) | `plugin.json`, `ui/main.ftl`, `README.md`, `LICENSE` |

## 2. Create your theme extension

Copy `examples/plugins/warm-paper/` to your own repository (for example `my-theme/`), and change `id` and `name` to a unique value such as `yourname.quiet-night` (the `plinth.*` prefix is reserved).

```text
my-theme/
├── plugin.json     # Extension manifest (uses schemas/plugin.schema.json)
├── theme.toml      # Colors & typography (uses schemas/theme-v2.schema.json)
├── README.md       # Short description, preview note, and supported modes
└── LICENSE         # License text (preserve upstream palette/font licenses)
```

- Single-mode themes use `color_scheme = "light"` or `"dark"` with a top-level `[palette]`.
- Adaptive themes use `color_scheme = "auto"` with `[light.palette]` and `[dark.palette]` (do **not** define a top-level `[palette]`).
- `[typography].paragraph_gap` is in `em` (`0.3`–`2.5`).
- See [themes.md](zh-CN/themes.md) and [theme-v2.schema.json](../schemas/theme-v2.schema.json) for full fields (`chrome`, `syntax`, `elements`, `backdrop`, `colorways`, `rhythms`, `fonts`).
- For all TOML themes, set `schema_version = 2` and use the [V2 schema](../schemas/theme-v2.schema.json). Use `shape.radius` for a shared radius and `components.control.radius` for a local override. Remove an override to inherit again. To convert an old manifest, run `cargo xtask theme migrate old.toml new.toml` in Plinth. The output must be a new file. Review the converted theme before packaging. The Python checker verifies the component fields. Run `cargo xtask theme check DIR --json` in Plinth for full validation.

## Writing templates and an optional right sidebar

Use a desktop build that supports templates and panels. The 0.1.4 client predates these features. You can test locally before a compatible release exists.

Create a folder named `notes` with a nonempty `README.md`, a `LICENSE` covering your work, and this `plugin.json`. Replace the ID, text and contents for your project. With a compatible Plinth source checkout, you can also create a starter by running `cargo xtask plugin new notes --id example.notes --templates` from the Plinth repository. The starter uses a different file path and command titles. Add your own README and license before using the Python checker.

```json
{
  "id": "example.notes",
  "name": "Field notes",
  "version": "1.0.0",
  "contributes": {
    "templates": [
      { "id": "entry", "title": "Insert field note", "path": "note.md" }
    ],
    "panels": [
      { "id": "notes", "title": "Field notes", "description": "Record an observation.", "actions": ["entry"] }
    ]
  }
}
```

Save the following Markdown as `note.md` in the same folder.

```markdown
## {{date}}

Observation {{cursor}}
```

- Each template creates an insertion command. Declare 1–256 templates with unique IDs made of lowercase ASCII letters, digits, hyphens or underscores. Use relative paths to UTF-8 `.md` or `.markdown` files of up to 1 MiB each. Avoid links, hidden paths and NUL bytes.
- Include text or document properties in every template. The checker rejects templates containing only whitespace or `{{cursor}}` markers.
- Omit `panels` for palette-only commands. A package can declare one native panel with `actions`, `groups`, or both. Use 1–32 groups to organize commands. For example, `"groups": [{ "title": "Field notes", "icon": "quote", "actions": ["entry"] }]` places the example command in a named group. Each template can belong to only one group. Ungrouped actions appear first.
- Titles are single lines of 1–80 characters. The optional plain-text panel description takes at most 240 characters on one line. To localize a title, use `%insert%` and define `{"insert": "Insert field note"}` in `locales/en-US.json` and its translation in `locales/zh-CN.json`. Plinth looks up each key in the interface language and related variants, then in English, then in the remaining language files sorted by language tag. English translations are recommended.

From this tools repository, point the checker at your folder. Write the ZIP outside that folder.

```sh
python3 scripts/check.py /path/to/notes --pack /path/to/notes.zip
```

1. In **Settings → Extensions → Install Manually**, select the ZIP. Check the commands and panel before confirming installation.
2. Open an editable local Markdown note. Use **F1** to find **Insert field note**. Check the date and caret, undo once, then choose **Open Field notes** and try the same action in the sidebar.
3. Disable the package. Its commands and panel should disappear while previous insertions remain. Increment the package version, repack, and update the disabled installation. Verify that it stays disabled. Enable it again and test removal. To recover an older template, repackage the previous content under a higher version and update again.

**Release boundary.** The sample ID `example.notes` is for local tests. All `example.*` IDs are excluded from submission instructions. Keep examples and test data outside release folders. For a real extension, choose your own ID and content. Once you have tested a published desktop version that supports the features, add `--min-plinth VERSION` to the packing command, replacing `VERSION` with the oldest compatible version you tested, at or above 0.1.5. Without it, template packaging emits no registration draft. Follow the publication steps below using your own ZIP and version.

## 3. Validate and pack (no Rust required)

Using Python 3.11+ inside a checkout of this repository:

```sh
python3 scripts/check.py /path/to/my-theme --pack /path/to/my-theme.zip
```

For TOML themes, add `--min-plinth VERSION` to generate a registration draft. Use the oldest tested Plinth release that supports the theme, at least 0.1.5.

This checks archive safety, strict JSON, `README` and `LICENSE`, resource-only policy, referenced files, and core `theme.toml` v2 fields, writes a reproducible ZIP, prints its SHA-256 digest, and prints a starter `registry/<id>.json` snippet for eligible packages.

To test locally in Plinth desktop: open **Settings → Extensions**, click **Install Manually…**, choose `my-theme.zip`, then pick the theme under **Settings → Appearance**.

> If you also have a Plinth source checkout, `cargo xtask theme check /path/to/my-theme --json` performs full WCAG contrast ratio diagnostics and `cargo xtask theme-preview` renders a sample image.

## 4. Publish to the catalog

1. Push your extension to a public GitHub repository.
2. Create a GitHub Release tagged `v1.0.0` and attach `my-theme.zip`.
3. Open a pull request in [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) adding only `registry/<id>.json`. Follow [registration.schema.json](https://github.com/DEEIX-AI/plinth-registry/blob/main/schemas/registration.schema.json).
4. Leave `index.json` to GitHub Actions. It updates the index after review and merge.

Send updates and withdrawals to [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) as well.

The checker looks for a public message ID in the declared language directory using the bundled baseline. The desktop validator checks Fluent syntax and variables. Platform limits come from the verified ZIP.
