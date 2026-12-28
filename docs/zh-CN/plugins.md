# Plinth 资源扩展开发与安装

以下 `cargo xtask` 命令从 [Plinth 源码目录](https://github.com/DEEIX-AI/plinth)运行。示例路径假定 `plinth` 与 `plinth-extensions` 位于同一父目录下。

[示例](../../examples/plugins) · [快速上手](quickstart.md) · [JSON Schema](../../schemas/plugin.schema.json) · [桌面安装流程](https://github.com/DEEIX-AI/plinth/blob/dev/crates/plinth-app/src/app/plugins/manager.rs)

Plinth 桌面版默认启用资源扩展，支持**配色主题（`themes`）**、**样式覆盖层（`styleOverlays`）**、**文件图标主题（`iconThemes`）**和**界面语言包（`localizations`）**。扩展仅提供声明式资源，不能运行本机程序。

用户可直接在「设置 → 通用 → 显示语言」安装和切换语言包，在「设置 → 外观」选择主题和文件图标，或在「设置 → 扩展」管理已安装扩展、浏览在线目录或手动安装本地 `.zip` / 文件夹。网页预览不提供扩展入口。

## 从图标包开始

在仓库根目录运行下列命令，生成示例、验证清单并打包。目录和 ZIP 必须尚不存在。

```sh
mkdir -p target
cargo xtask plugin new target/paper --id example.paper
cargo xtask plugin check target/paper --json
cargo xtask plugin pack target/paper target/paper.zip
```

下面的命令会写入当前用户的扩展目录。测试时先按[存储说明](https://github.com/DEEIX-AI/plinth/blob/dev/docs/zh-CN/CONTRIBUTING.md#隔离测试)设置临时数据目录，安装与启动共用同一组环境变量。

```sh
cargo xtask plugin install target/paper.zip
cargo xtask plugin list
cargo run --locked -p plinth -- --new-instance
```

安装后在「设置 → 外观 → 文件图标」选择 **Paper** 即可生效。找不到主题或匹配项时回退到内置图标。原有系统图标选项仍可单独选择。

## 清单规范（`plugin.json`）

`plugin.json` 允许注释和末尾逗号（社区目录提交的 ZIP 须使用严格 JSON）。字段定义见 [JSON Schema](../../schemas/plugin.schema.json)（同步自 `DEEIX-AI/plinth`），也可用 `cargo xtask plugin schema` 导出。

```json
{
  "id": "example.paper",
  "name": "Paper",
  "version": "1.0.0",
  "contributes": {
    "iconThemes": [
      { "id": "paper", "label": "Paper", "path": "theme.json" }
    ]
  }
}
```

| 声明 | 桌面端实际行为 |
| --- | --- |
| `themes` | 将 Plinth `theme.toml` 或 JSONC 配色主题加入「设置 → 外观」 |
| `styleOverlays` | 叠加在当前主题之上的声明式样式覆盖层 TOML 文件 |
| `iconThemes` | 将文件图标主题加入「设置 → 外观 → 文件图标」 |
| `localizations` | 将 Fluent 界面语言包加入「设置 → 通用 → 显示语言」（须为独立单语包） |
| `locales/*.json` | 按当前界面语言查找 `%key%` 格式的扩展名称、说明和图标标签 |

整包按纯资源规则准入：只要清单包含不受支持的 `contributes` 项或非空 `permissions`，桌面端与目录校验都会拒绝加载或安装该包。已发布的早期语言包中的旧字段 `"winc"` 与空数组 `"permissions": []` 会被静默兼容，新扩展无需填写。

`cargo xtask plugin check` 输出的 `compatible` 表示满足当前平台约束，`canActivate` 表示整包可通过准入并激活，`resourceIssue` 为 `null` 表示符合纯资源策略。使用 `plugin enable ID` / `plugin disable ID` 切换启停状态，更新会保留已停用状态。

## 界面语言包

在「设置 → 通用 → 显示语言」选择任意在线或内置语言包即可安装并即时切换，macOS 菜单栏与 Dock 菜单也会随语言切换实时更新。简体中文和英文已内置，无需额外安装。

语言包不能声明权限。破坏性或安全相关确认框（如永久删除、恢复备份、安装与移除扩展等）保持宿主可信文案；非破坏性提示走常规本地化目录。

### 编写自己的翻译

每种语言用一个目录保存 UTF-8 的 `.ftl` 文件，目录相对于包根目录，且每个语言包只能包含单个 `localizations` 声明。用 BCP 47 标签标识语言，用该语言的自称作为 `name`：

```json
{
  "id": "example.fr",
  "name": "Français",
  "version": "1.0.0",
  "contributes": {
    "localizations": [
      { "locale": "fr-FR", "name": "Français", "dir": "ui" }
    ]
  }
}
```

```ftl
common-save = Enregistrer
settings-title = Réglages
settings-theme-removed = Thème { $id } supprimé
```

对照[内置英文消息](https://github.com/DEEIX-AI/plinth/tree/dev/crates/plinth-i18n/locales/en-US/)保留原键名和参数。缺失或格式化失败的消息会回退到英文。扩展自身的名称、说明和图标标签通过 `locales/<语言标签>.json` 翻译。

```bash
cargo xtask plugin check crates/plinth-app/language-packs/fr-FR
cargo xtask plugin pack crates/plinth-app/language-packs/fr-FR french.zip
```

### 官方包的唯一来源

[公开扩展仓库](https://github.com/DEEIX-AI/plinth-extensions)的 `official/language-<tag>/ui/main.ftl` 是全部 12 个官方在线语言包的唯一编辑入口（详见[官方发布规范](catalog.md)）。

应用仓库的 `crates/plinth-app/language-packs/` 保存从同一批官方 ZIP 导入的离线快照，每个包的 ID、版本、附件名和 SHA-256 记录在 `lock.json`。

## 图标映射

`path` 相对于扩展根目录。映射中的 PNG 或独立 SVG 路径相对于映射文件所在目录，均使用 `/` 分隔：

```json
{
  "defaults": {
    "fileNames": { "README.md": "readme.svg" },
    "fileExtensions": { "md": "paper.svg" },
    "folderNames": { "assets": "assets.png" },
    "folderNamesExpanded": { "assets": "assets-open.png" },
    "folder": "folder.svg",
    "folderExpanded": "open.svg"
  },
  "dark": { "fileExtensions": { "md": "paper-dark.svg" } }
}
```

- 文件按完整文件名、最后一个扩展名、`file` 的顺序匹配。文件名区分大小写，扩展名忽略 ASCII 大小写。
- 展开的目录依次查找专属展开图标、专属普通图标、通用展开图标和通用普通图标；每一级先用 `light` 或 `dark` 覆盖，再查 `defaults`。
- 选择保存到 `ui.fileIconTheme`，值形如 `example.paper:paper`。选择内置或系统图标时清除该值。
- 每包最多 32 个图标主题、512 个不同的图标文件和 8,192 条映射；每个图标最多 256 KiB，PNG 每边最多 1,024 像素。SVG 不支持嵌套图片、脚本、外部对象和 `use`。

## 安装、更新与商店发布

- **桌面端管理**：打开「设置 → 扩展」，支持从在线目录安装/更新、点击「手动安装…」选择本地 ZIP 或文件夹，以及从本机备份恢复已移除的扩展。
- **隐私与校验**：点击「发现扩展」「可用更新」或从外观、语言菜单进入分类时才请求 [商店目录](https://github.com/DEEIX-AI/plinth-registry/blob/main/index.json)（旧版客户端读取[官方发布索引](https://github.com/DEEIX-AI/plinth-extensions/blob/main/index.json)），不上传本地清单或搜索词。下载包时强制核验 SHA-256、最低 Plinth 版本、ID 与版本。
- **命令行管理**：`cargo xtask plugin install SOURCE` 支持本地目录或 ZIP 归档（最大 20 MiB、最多 4,096 项、禁止符号链接）。重复安装拒绝覆盖，需用 `plugin update ID SOURCE` 显式替换；`plugin remove ID` 会保留本地备份。
