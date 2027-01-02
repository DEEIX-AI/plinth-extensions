# 快速上手：开发并上架 Plinth 扩展

[English](../quickstart.md) · 简体中文

本指南面向社区作者，介绍如何在**不克隆 Plinth 源码、不安装 Rust**的前提下开发、校验、打包并上架配色主题、样式覆盖层、文件图标主题、写作模板、右栏面板或界面语言包。扩展与主题的 JSON Schema 位于本仓库的 [schemas/](../../schemas/) 目录中。

## 1. 选择起始模板

| 扩展类型 | 推荐模板 | 核心文件 |
| --- | --- | --- |
| 主题扩展（推荐上架商店） | [examples/plugins/warm-paper](../../examples/plugins/warm-paper) | `plugin.json`、`theme.toml`、`README.md`、`LICENSE` |
| 纯本地主题（仅外观导入） | [examples/themes/plinth.ash](../../examples/themes/plinth.ash) | `theme.toml`、可选 `cover.webp` 与 `fonts/` |
| JSONC 主题扩展 | [examples/plugins/notebook](../../examples/plugins/notebook) | 仅供开发。复制 `plugin.json`、`lake.json` 后更换 ID，检查前自行补齐 README 和许可证。 |
| 界面语言包 | [official/language-fr-FR](../../official/language-fr-FR) | `plugin.json`、`ui/main.ftl`、`README.md`、`LICENSE` |

## 2. 编写主题扩展

复制 `examples/plugins/warm-paper/` 到你自己的公开仓库（例如 `my-theme/`），将 `id` 与 `name` 改为唯一标识（如 `yourname.quiet-night`，`plinth.*` 前缀保留给官方）：

```text
my-theme/
├── plugin.json     # 扩展清单（对应 schemas/plugin.schema.json）
├── theme.toml      # 配色与排版（对应 schemas/theme-v2.schema.json）
├── README.md       # 简介、支持的明暗模式与说明
└── LICENSE         # 许可证文本（须保留上游配色/字体许可证）
```

- 单模式主题使用 `color_scheme = "light"` 或 `"dark"`，在顶层写 `[palette]`。
- 自适应主题使用 `color_scheme = "auto"`，分别写 `[light.palette]` 与 `[dark.palette]`（**不要**再写顶层 `[palette]`）。
- `[typography].paragraph_gap` 单位为 `em`（合法范围 `0.3–2.5`）。
- 完整字段（`chrome`、`syntax`、`elements`、`backdrop`、`colorways`、`rhythms`、`fonts`）见[主题清单 v2](themes.md) 和 [theme-v2.schema.json](../../schemas/theme-v2.schema.json)。
- 所有 TOML 主题使用 `schema_version = 2`，详见 [V2 组件样式](themes.md#v2-组件样式) 和 [V2 清单](../../schemas/theme-v2.schema.json)。

## 写作模板与可选的右侧栏

使用已支持模板和面板的桌面构建。正式版 0.1.4 尚无此能力。兼容版本发布前，可以先在本地试装。

创建 `notes` 目录，放入非空的 `README.md`、适用于你作品的 `LICENSE`，并将以下内容保存为 `plugin.json`。实际开发时请替换 ID、文案和模板内容。如果已有支持此功能的 Plinth 源码，也可以在主仓根目录执行 `cargo xtask plugin new notes --id example.notes --templates` 生成起始文件。生成的文件路径和命令标题与下文不同。使用 Python 校验前请自行补齐 README 和许可证。

```json
{
  "id": "example.notes",
  "name": "观察笔记",
  "version": "1.0.0",
  "contributes": {
    "templates": [
      { "id": "entry", "title": "插入观察记录", "path": "note.md" }
    ],
    "panels": [
      { "id": "notes", "title": "观察笔记", "description": "记录一条现场观察。", "actions": ["entry"] }
    ]
  }
}
```

在同一目录中创建 `note.md`，写入以下 Markdown 内容。

```markdown
## {{date}}

观察 {{cursor}}
```

- 每个模板自动生成一条插入命令。每个包可声明 1–256 个模板。ID 由小写英文字母、数字、连字符或下划线组成，同一包内不能重复。使用包内相对路径，文件须为 UTF-8 编码的 `.md` 或 `.markdown`，每个最多 1 MiB，不含链接路径、隐藏路径或 NUL 字节。
- 每个模板须包含正文或文档属性。只有空白或 `{{cursor}}` 的模板会被拒绝。
- 只需要命令面板时省略 `panels`。每个包最多提供一个原生右栏面板，可填写 `actions`、`groups` 或同时提供两者。可以用 1–32 个分组整理命令。例如，`"groups": [{ "title": "观察笔记", "icon": "quote", "actions": ["entry"] }]` 将上面的命令放到一个命名分组中。每个模板只能归入一个组，未分组的命令排在前面。
- 标题为单行 1–80 个字符，面板说明可省略，最多 240 个字符的单行纯文本。使用 `%insert%` 引用多语言标题时，在 `locales/zh-CN.json` 中写入 `{"insert": "插入观察记录"}`，建议在 `locales/en-US.json` 提供英文译文。Plinth 会逐个词条查找，优先使用界面语言和同语种变体，其次使用英文，最后按语言标签顺序查找其余词表。

在本工具仓根目录运行以下命令，将 ZIP 输出到插件目录外。

```sh
python3 scripts/check.py /path/to/notes --pack /path/to/notes.zip
```

1. 在「设置 → 扩展 → 手动安装」中选择 ZIP。核对新增的命令和面板后确认安装。
2. 打开可编辑的本地 Markdown 笔记。按 **F1** 搜索「插入观察记录」。检查日期和光标位置，撤销一次，再选择「打开观察笔记」，从右栏执行同一动作。
3. 停用插件，检查命令和面板是否消失，已插入的文字应保留。提高插件版本号，重新打包并更新已停用的插件，确认它仍保持停用。重新启用后测试移除。若要恢复旧模板，以更高的版本号重新打包旧内容，再执行更新。

**发布边界。** `example.notes` 只用于本地练习。工具不会为 `example.*` 生成投稿说明。正式发布目录中请勿放入示例和测试数据。开发自己的扩展时请改用独立 ID 和内容。在支持相关功能的桌面版本正式发布并完成试装后，为打包命令添加 `--min-plinth VERSION`。将 `VERSION` 替换为你已验证的最低兼容版本，须为 0.1.5 或更高版本。省略该参数时，模板包只用于本地试装。按下方流程提交时请使用自己的 ZIP 和版本号。

## 3. 免编译本地校验与打包

在本仓库目录中使用 Python 3.11+ 运行：

```sh
python3 scripts/check.py /path/to/my-theme --pack /path/to/my-theme.zip
```

TOML 主题打包时，添加 `--min-plinth VERSION` 才会生成投稿模板。填写实际试装通过的最低 Plinth 版本，至少为 0.1.5。

该脚本会检查归档安全性、严格 JSON、`README` 与 `LICENSE`、纯资源准入规则、引用文件以及 `theme.toml` 核心规则，生成可复现的 ZIP 包，并输出 SHA-256 摘要。满足投稿条件的包还会输出 `registry/<id>.json` 模板。

桌面端本地试装：打开「设置 → 扩展」，点击「手动安装…」，选中 `my-theme.zip` 安装后，即可在「设置 → 外观」选择该主题。

> 若本机同时有 Plinth 源码，还可运行 `cargo xtask theme check /path/to/my-theme --json` 查看完整的 WCAG 对比度诊断，或用 `cargo xtask theme-preview` 生成预览图。

## 4. 上架到扩展商店

1. 将扩展推送到公开的 GitHub 仓库。
2. 创建 `v1.0.0` GitHub Release 并上传 `my-theme.zip` 作为附件。
3. 向 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 提交 PR，仅添加 `registry/<id>.json`，格式见 [registration.schema.json](https://github.com/DEEIX-AI/plinth-registry/blob/main/schemas/registration.schema.json)。
4. 审核合入后 CI 自动生成 `index.json`，请勿手动修改。

后续更新或撤下也请在 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 办理。

本地检查会在声明的语言目录内查找至少一个公开翻译键，使用仓库随附的基准。桌面校验器进一步检查 Fluent 语法和变量。系统限制取自已核验的 ZIP。
