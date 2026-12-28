# Plinth Extensions

[English](README.md) · 简体中文

[Plinth](https://github.com/DEEIX-AI/plinth) 官方扩展、翻译和作者工具。扩展商店目录由 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 维护。

## 官方扩展

- **界面语言包**：12 个官方界面语言包（`ja`、`ko`、`zh-TW`、`de`、`fr`、`es`、`pt-BR`、`it`、`nl`、`pl`、`sv`、`hi`），位于 [`official/`](official/)；简中与英文已内置。

另有三个面向 Plinth 0.1.4 及以上版本的可选扩展。[Desktop 98](official/desktop-98) 提供复古浅色主题，[Material Files](official/material-files) 更换笔记本文件图标，[Markdown Callouts](official/callouts) 通过 F1 或右侧栏插入五种提示块。三个包均单独下载。

## 安装

Plinth 桌面版默认启用资源扩展：
- 在 **设置 → 通用 → 显示语言** 中即可直接安装并切换界面语言（缺失词条自动回退到英文）。
- 在 **设置 → 外观** 或 **设置 → 扩展** 中浏览并安装主题、文件图标包，也可通过 **手动安装** 导入下载的 `.zip` 包。

扩展仅提供声明式资源，不能启动本机程序。

Plinth 本体问题请前往 [DEEIX-AI/plinth](https://github.com/DEEIX-AI/plinth) 反馈；社区扩展的问题请前往各自作者仓库反馈。

## 开发与提交

[快速上手](docs/zh-CN/quickstart.md)介绍了如何试装写作模板和原生右侧栏面板。案例仅供本地开发，请使用自己的 ID 和内容发布。

1. 选择模板：[examples/plugins/warm-paper](examples/plugins/warm-paper)（`theme.toml` 主题）或 [examples/plugins/notebook](examples/plugins/notebook)（JSONC 主题）。
2. 使用 Python 3.11+ 本地校验并打包（无需 Rust）：
   ```sh
   python3 scripts/check.py path/to/your-extension --pack your-extension.zip
   ```
3. 将 `.zip` 作为附件发布到你自己公开仓库的 GitHub Release。
4. 向 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 提交 `registry/<id>.json`。

[快速上手](docs/zh-CN/quickstart.md) · [官方发布规范](docs/zh-CN/catalog.md) · [主题清单](docs/zh-CN/themes.md) · [扩展开发指南](docs/zh-CN/plugins.md) · [JSON Schemas](schemas/)

## 目录结构

| 路径 | 说明 |
| --- | --- |
| `official/` | 本仓库维护并发布的官方扩展 |
| `registry/` | 社区登记迁移说明 |
| `examples/` | 开发参考示例与主题模板（不进入目录） |
| `schemas/` | 扩展清单、主题、官方包元数据与发布索引的 JSON Schema |
| `docs/` | 快速上手、目录规范与开发文档 |

CI 在核验官方发布包后生成 [index.json](index.json)，供旧版 Plinth 和新目录仓库读取。请勿手工修改。
