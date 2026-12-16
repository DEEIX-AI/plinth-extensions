# Plinth Extensions

Official extensions and the reviewed community catalog for Plinth. This is a preview for desktop builds with experimental extensions enabled. Check your build for **Settings → Extensions** before downloading.

这里是 Plinth 官方扩展和社区目录。当前面向支持实验性扩展的桌面构建。请先确认你的版本有「设置 → 扩展」。日、韩、德、法四种语言包均为部分翻译预览。

| Extension | Contents |
| --- | --- |
| [Oolong](official/theme-oolong) | Warm light theme · 乌龙茶色浅色主题 |
| [Tide](official/theme-tide) | Deep blue dark theme · 潮汐深色主题 |
| [Folio](official/icons-folio) | File and folder icons · 文件和文件夹图标 |
| [日本語](official/language-ja-JP) · [한국어](official/language-ko-KR) · [Deutsch](official/language-de-DE) · [Français](official/language-fr-FR) | Interface previews · 界面语言预览 |

## Install · 安装

Enable extensions and open Discover, or download an individual ZIP from [Releases](../../releases) and choose Install → ZIP. Review its publisher, version and permissions. Choose a theme or file icons under Appearance, or a language under General. Untranslated messages fall back to English.

启用扩展后进入「发现」，也可在 [Releases](../../releases) 下载单个 ZIP，选择「安装 → ZIP」。检查发布者、版本和权限后确认。主题和文件图标在「外观」里切换，界面语言在「通用」里选择。未翻译的文案回退到英文。

## Publish · 发布

See [the submission guide](CONTRIBUTING.md). Community authors own their repositories and releases. The optional [plinth-plugin topic](https://github.com/topics/plinth-plugin) helps discovery on GitHub. Listing in Plinth requires a reviewed submission.

社区作者自行管理仓库和发行包，按[提交指南](CONTRIBUTING.md)登记。可添加 GitHub 话题 `plinth-plugin` 方便搜索。话题不会自动授予上架资格。

## Catalog

[Machine-readable index](index.json) · [Release history](../../releases)

```sh
python3 -m unittest discover -s scripts
python3 scripts/catalog.py
```

Python 3.11+, curl and no third-party Python modules are needed. Inspect `dist/index.json` locally. Only the trusted main branch publishes versioned ZIPs and advances the live index after verifying checksums. Do not edit the generated index.
