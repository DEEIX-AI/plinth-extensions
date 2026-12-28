# 快速上手：开发并上架 Plinth 扩展

[English](../quickstart.md) · 简体中文

本指南面向社区作者，介绍如何在**不克隆 Plinth 源码、不安装 Rust**的前提下开发、校验、打包并上架配色主题、样式覆盖层、文件图标主题或界面语言包。扩展与主题的 JSON Schema 位于本仓库的 [schemas/](../../schemas/) 目录中。

## 1. 选择起始模板

| 扩展类型 | 推荐模板 | 核心文件 |
| --- | --- | --- |
| 主题扩展（推荐上架商店） | [examples/plugins/warm-paper](../../examples/plugins/warm-paper) | `plugin.json`、`theme.toml`、`README.md`、`LICENSE` |
| 纯本地主题（仅外观导入） | [examples/themes/plinth.ash](../../examples/themes/plinth.ash) | `theme.toml`、可选 `cover.webp` 与 `fonts/` |
| JSONC 主题扩展 | [examples/plugins/notebook](../../examples/plugins/notebook) | `plugin.json`、`lake.json`、`README.md`、`LICENSE` |
| 界面语言包 | [official/language-fr-FR](../../official/language-fr-FR) | `plugin.json`、`ui/main.ftl`、`README.md`、`LICENSE` |

## 2. 编写主题扩展

复制 `examples/plugins/warm-paper/` 到你自己的公开仓库（例如 `my-theme/`），将 `id` 与 `name` 改为唯一标识（如 `yourname.quiet-night`，`plinth.*` 前缀保留给官方）：

```text
my-theme/
├── plugin.json     # 扩展清单（对应 schemas/plugin.schema.json）
├── theme.toml      # 配色与排版（对应 schemas/theme-v1.schema.json）
├── README.md       # 简介、支持的明暗模式与说明
└── LICENSE         # 许可证文本（须保留上游配色/字体许可证）
```

- 单模式主题使用 `color_scheme = "light"` 或 `"dark"`，在顶层写 `[palette]`。
- 自适应主题使用 `color_scheme = "auto"`，分别写 `[light.palette]` 与 `[dark.palette]`（**不要**再写顶层 `[palette]`）。
- `[typography].paragraph_gap` 单位为 `em`（合法范围 `0.3–2.5`）。
- 完整字段（`chrome`、`syntax`、`elements`、`backdrop`、`colorways`、`rhythms`、`fonts`）见[主题清单 v1](themes.md) 和 [theme-v1.schema.json](../../schemas/theme-v1.schema.json)。

## 3. 免编译本地校验与打包

在本仓库目录中使用 Python 3.11+ 运行：

```sh
python3 scripts/check.py /path/to/my-theme --pack /path/to/my-theme.zip
```

该脚本会检查归档安全性、严格 JSON、`README` 与 `LICENSE`、纯资源准入规则、引用文件以及 `theme.toml` 核心规则，生成可复现的 ZIP 包，并直接输出 SHA-256 摘要和 `registry/<id>.json` 模板。

桌面端本地试装：打开「设置 → 扩展」，点击「手动安装…」，选中 `my-theme.zip` 安装后，即可在「设置 → 外观」选择该主题。

> 若本机同时有 Plinth 源码，还可运行 `cargo xtask theme check /path/to/my-theme --json` 查看完整的 WCAG 对比度诊断，或用 `cargo xtask theme-preview` 生成预览图。

## 4. 上架到扩展商店

1. 将扩展推送到公开的 GitHub 仓库。
2. 创建 `v1.0.0` GitHub Release 并上传 `my-theme.zip` 作为附件。
3. 向 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 提交 PR，仅添加 `registry/<id>.json`，格式见 [registration.schema.json](https://github.com/DEEIX-AI/plinth-registry/blob/main/schemas/registration.schema.json)。
4. 审核合入后 CI 自动生成 `index.json`，请勿手动修改。

后续更新或撤下也请在 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 办理。
