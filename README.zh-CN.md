# Plinth Extensions

[English](README.md) · 简体中文

[Plinth](https://github.com/DEEIX-AI/plinth) 官方扩展与社区扩展目录，提供配色主题、样式覆盖层、文件图标主题和界面语言包。

## 官方扩展

- **界面语言包**：12 个官方界面语言包（`ja`、`ko`、`zh-TW`、`de`、`fr`、`es`、`pt-BR`、`it`、`nl`、`pl`、`sv`、`hi`），位于 [`official/`](official/)；简中与英文已内置。

## 安装

Plinth 桌面版默认启用资源扩展：
- 在 **设置 → 通用 → 显示语言** 中即可直接安装并切换界面语言（缺失词条自动回退到英文）。
- 在 **设置 → 外观** 或 **设置 → 扩展** 中浏览并安装主题、文件图标包，也可通过 **手动安装** 导入下载的 `.zip` 包。

扩展仅提供声明式资源，不能启动本机程序。

Plinth 本体问题请前往 [DEEIX-AI/plinth](https://github.com/DEEIX-AI/plinth) 反馈；社区扩展的问题请前往各自作者仓库反馈。

## 开发与提交

1. 选择模板：[examples/plugins/warm-paper](examples/plugins/warm-paper)（`theme.toml` 主题）或 [examples/plugins/notebook](examples/plugins/notebook)（JSONC 主题）。
2. 使用 Python 3.11+ 本地校验并打包（无需 Rust）：
   ```sh
   python3 scripts/check.py path/to/your-extension --pack your-extension.zip
   ```
3. 将 `.zip` 作为附件发布到你自己公开仓库的 GitHub Release。
4. Fork 本仓库并提交 PR，仅新增 `registry/<id>.json`（详见 [CONTRIBUTING.md](CONTRIBUTING.md)）。

[快速上手](docs/zh-CN/quickstart.md) · [目录与审核规范](docs/zh-CN/catalog.md) · [主题清单](docs/zh-CN/themes.md) · [扩展开发指南](docs/zh-CN/plugins.md) · [JSON Schemas](schemas/)

## 目录结构

| 路径 | 说明 |
| --- | --- |
| `official/` | 本仓库维护并发布的官方扩展 |
| `registry/` | 社区扩展登记文件（`<id>.json`），指向公开 GitHub Release |
| `examples/` | 开发参考示例与主题模板（不进入目录） |
| `schemas/` | 清单、登记文件与目录索引的 JSON Schema |
| `docs/` | 快速上手、目录规范与开发文档 |

`index.json` 由 CI 在审核合入后自动生成，请勿手工修改。
