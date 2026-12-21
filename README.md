# Plinth Extensions

[Quickstart](docs/quickstart.md) ([中文](docs/zh-CN/quickstart.md)) · [Catalog Spec](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)) · [Themes](docs/zh-CN/themes.md) · [Plugins](docs/zh-CN/plugins.md) · [Publish](CONTRIBUTING.md) · [Schemas](schemas)

Official extensions and the reviewed community catalog for Plinth. Enable **Settings → Extensions** on desktop for resource packages. Commands that run local programs require a build with `experimental-modules`.

这里是 Plinth 官方扩展和社区目录。桌面版可在「设置 → 扩展」中启用资源包。运行本机命令需要启用 `experimental-modules` 的构建。目前提供官网全部 12 个外部语种的官方完整翻译包（简中与英文已内置）。

[日本語](official/language-ja-JP) · [한국어](official/language-ko-KR) · [Deutsch](official/language-de-DE) · [Français](official/language-fr-FR) · [繁體中文](official/language-zh-TW) · [Español](official/language-es-ES) · [Português (Brasil)](official/language-pt-BR) · [Italiano](official/language-it-IT) · [Nederlands](official/language-nl-NL) · [Polski](official/language-pl-PL) · [Svenska](official/language-sv-SE) · [हिन्दी](official/language-hi-IN)

[Translate Plinth · 参与翻译](translations/README.md) · [Message reference · 词条基准](translations/baseline.json)

## Install · 安装

Enable extensions and open **Settings → General → Display Language**. Select a preview language or choose **Get More Language Packs** to browse the catalog. For a downloaded ZIP, use **Extensions → Install Manually**, enable the pack, then select it under General. Missing messages fall back to English.

启用扩展后，进入「设置 → 通用 → 显示语言」添加预览语言，或选择「获取更多语言包」浏览目录。下载的 ZIP 可以在「扩展」中手动安装，启用后回到通用设置切换。缺失的译文会回退到英文。

## Examples · 开发示例

[Theme extension template · 主题扩展示例](examples/plugins/warm-paper) · [Themes · 纯主题](examples/themes) · [Plugins · 插件](examples/plugins) · [主题清单](docs/zh-CN/themes.md) · [扩展开发与安装](docs/zh-CN/plugins.md)

Validate and pack locally with Python 3.11+ (no Rust required):

```sh
python3 scripts/check.py examples/plugins/warm-paper --pack warm-paper.zip
```

The examples come from [Plinth](https://github.com/DEEIX-AI/plinth) under [GPL-3.0-or-later](https://github.com/DEEIX-AI/plinth/blob/dev/LICENSE), with [Dracula’s license](examples/themes/dracula-theme.theme-dracula/LICENSE) included separately. The catalog excludes examples. Review commands before granting an extension permission to run them.

## Publish · 发布

See [the submission guide](CONTRIBUTING.md), [catalog specification](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)), and [JSON Schemas](schemas). Community authors own their repositories and releases. The optional [plinth-plugin topic](https://github.com/topics/plinth-plugin) helps discovery on GitHub. Listing in Plinth requires a reviewed submission.

社区作者自行管理仓库和发行包，按[提交指南](CONTRIBUTING.md)登记。可添加 GitHub 话题 `plinth-plugin` 方便搜索。话题不会自动授予上架资格。

## Catalog

[Machine-readable index](index.json) · [Release history](https://github.com/DEEIX-AI/plinth-extensions/releases)

```sh
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r translations/requirements.txt
.venv/bin/python scripts/translations.py
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```

Use Python 3.11+ and curl. Only the translation checks need the pinned Fluent parser. Inspect `dist/index.json` locally. Only the trusted main branch publishes versioned ZIPs and advances the live index after verifying checksums. Do not edit the generated index.
