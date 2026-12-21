# Plinth 扩展目录与审核规范

[English](../catalog.md) · 简体中文

本文档定义 `plinth-extensions` 目录的包结构、校验规则、安全审核红线、生命周期治理以及维护者发布流程。清单与主题字段说明见[快速上手](quickstart.md)、[扩展开发指南](plugins.md)、[主题清单 v1](themes.md)，以及已同步在本仓的 [plugin.schema.json](../../schemas/plugin.schema.json) 与 [theme-v1.schema.json](../../schemas/theme-v1.schema.json)。

## 仓库目录与 Schema

| 路径 | 用途 |
| --- | --- |
| `official/` | 由本仓库构建和发布的官方扩展包 |
| `registry/` | 社区扩展登记文件（`<id>.json`），指向公开 GitHub Release |
| `schemas/` | 目录元数据与索引的 JSON Schema（Draft 2020-12） |
| `translations/` | 开放 Fluent 词条基准（`baseline.json`）与翻译贡献指南 |
| `examples/` | 可编辑的开发示例主题与插件（不进入目录） |
| `index.json` | 由 CI 自动生成的目录索引，禁止手工修改 |

目录 Schema：

- [registration.schema.json](../../schemas/registration.schema.json) — 社区登记文件 `registry/<id>.json`
- [listing.schema.json](../../schemas/listing.schema.json) — 官方目录信息 `official/<目录>/listing.json`
- [index.schema.json](../../schemas/index.schema.json) — 自动发布的 `index.json`
- [plugin.schema.json](../../schemas/plugin.schema.json) — `plugin.json` 扩展清单（同步自 `DEEIX-AI/plinth`）
- [theme-v1.schema.json](../../schemas/theme-v1.schema.json) — `theme.toml` v1 主题清单（同步自 `DEEIX-AI/plinth`）

## 打包与归档约束

所有官方与社区发行 ZIP 均须通过 `scripts/catalog.py` 校验：

- 压缩包不超过 40 MiB，解压后不超过 20 MiB，最多 4,096 项。
- 根目录须有严格 JSON 格式的 `plugin.json`（禁止重复键、注释和尾随逗号），大小不超过 256 KiB。
- 仅允许未加密的 `STORED` 或 `DEFLATED` 条目，并通过 CRC 完整性检查。
- 禁止符号链接、隐藏文件（以 `.` 开头）、空路径段、反斜杠、冒号、以空格或点结尾的路径名，以及大小写冲突路径。
- 官方包构建会固定时间戳与文件权限，确保发行 ZIP 的 SHA-256 可复现。

各类扩展包结构要求：

| 类型 | 目录与文件要求 |
| --- | --- |
| 官方语言包（`localizations`） | `official/language-<BCP47>/` 内严格只包含 `plugin.json`、`listing.json`、`ui/main.ftl`。ID 须为 `plinth.locale-<tag_lower>`，仅声明单个 `localizations` 贡献且不得申请任何权限。 |
| 主题包（`themes`） | 应包含 `theme.toml`（或 JSON 主题）、`README.md` 与 `LICENSE`（保留上游配色/字体许可证），建议附带 `cover.webp`。提供 `frame`、`card`、`text`、`text_muted`/`textMuted`、`accent`、`selection` 六个纯 RGB 十六进制色时，目录会自动生成 `themePreview`。 |
| 图标、片段与工具扩展 | 应包含 `README.md`（说明用途、依赖的外部程序与平台支持）、`LICENSE` 以及清单引用的全部资源文件。 |

`official/<目录>/listing.json` 不会被打入发行 ZIP。

## 身份、版本与兼容性

- 扩展 ID 须匹配 `^[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+$`，最长 80 个字符。
- `plinth.*` 前缀与仓库 `DEEIX-AI/plinth-extensions` 保留给官方扩展。
- 社区登记文件名必须为 `<id>.json`。ZIP 内清单的 `id`、`version` 以及 SHA-256 必须与登记文件完全一致。
- 版本号采用严格三段式 SemVer（`MAJOR.MINOR.PATCH`）。只要包内容字节发生变化就必须递增版本；禁止版本回退或覆盖已发布的 GitHub Release 附件。
- `minPlinth`（默认 `0.1.0-beta.5`）声明最低兼容 Plinth 版本，与 `plugin.json` 中的 `winc` 兼容字段独立校验。
- 目录最多收录 1,000 个扩展，ID 必须唯一。分类由清单 `contributes` 自动推导：`themes`、`iconThemes` → `icons`、`localizations` → `languages`、`snippets` → `writing`、`commands`/`formatters` → `tools`。

## 安全与权限审核红线

Plinth 将扩展分为两个信任级别：

- **L0 资源包**（`themes`、`iconThemes`、`localizations`、`snippets`）：不申请 `process` 权限。桌面资源版只要发现包内声明了命令、额外能力或进程权限，会拒绝加载整个包。
- **L1 进程扩展**（`commands`、`formatters` 或任何声明 `permissions: [{ "kind": "process", ... }]` 的包）：仅在实验构建可用，默认停用，需用户显式启用并在每次运行前单独确认。

审核红线：

1. **界面语言包严禁申请进程权限。**
2. **禁止静默下载或安装可执行文件。** 扩展只能调用用户本机已安装的程序，不得在安装或运行期间悄悄拉取二进制或远程脚本。
3. **禁止在 shell 字符串中直接插值变量。** 不要将文档、路径或用户输入拼入 `sh`、`bash`、`zsh`、`powershell`、`pwsh` 的 `-c`/`-Command` 字符串；应通过结构化 `args` 数组传参。
4. **禁止覆盖宿主保留环境变量。**
5. **最小权限与透明披露。** 仅申请必要权限，严禁包含密钥、令牌或个人数据；须在 `README.md` 与 PR 说明中完整列出依赖的外部程序、许可证和支持的操作系统。

自动化检查（`catalog.py`、`translations.py`、`unittest`）仅验证结构与摘要，不代表扩展已通过安全性或授权合规认定。

## 生命周期与治理规则

- **首次提交**：Fork 本仓库，仅提交 `registry/<id>.json` 的 PR，不要修改 `index.json`。
- **版本更新**：递增 `version`，在公开仓库发布新 Release 附件，再提交 PR 更新 `registry/<id>.json`。
- **主动撤下**：通过 PR 删除 `registry/<id>.json` 并说明原因。撤下仅停止新发现与更新提示，不会卸载用户本机已安装的副本。
- **弃用与替代**：建议在撤下前或同时，在扩展仓库 `README.md` 与 Release 说明中标明弃用状态和替代方案。
- **安全紧急下架**：若扩展存在恶意行为、严重安全漏洞、侵权或危及宿主安全，维护者可直接移除登记并在对应 Issue/PR 中留档说明。
- **仓库改名或维护权转交**：`scripts/catalog.py` 默认禁止变更已收录扩展的 `repository` 字段。合法的仓库迁移或转交须由原仓库维护者公开确认，并经目录维护者人工审核后方可更新基准。

## 维护者发布与同步手册

### 官方扩展发布

1. 修改 `official/<目录>/`，确保 `listing.json` 的 `en`/`zh` 简介精炼（1–240 个可打印字符），包内容变更时必须递增 `plugin.json` 版本号。
2. 本地执行检查：

```sh
.venv/bin/python scripts/translations.py --coverage
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```

3. 检查生成的 `dist/index.json`。PR 中禁止提交 `index.json`，CI 会直接拒绝修改。
4. 合入 `main` 后，`.github/workflows/catalog.yml` 会依次执行 `validate` 和 `publish`，为新版本创建 GitHub Release、核验所有已发布 ZIP 的 SHA-256，并自动提交刷新后的 `index.json`。
5. 若刚创建 Release 附件后立即校验时遇到短暂 CDN 404，直接在 GitHub Actions 重试失败任务即可——`publish()` 为幂等实现，会逐一核验摘要。

### 语言包基准同步流程

当 Plinth 主仓新增、删除或修改内置 Fluent 文案及变量时，先从 Plinth 仓库导出最新基准：

```sh
export EXT=../plinth-extensions
cargo run --locked -p plinth-i18n --example translation-baseline -- "$EXT/translations/baseline.json"
```

1. 对比新旧基准差异：

```sh
git show HEAD:translations/baseline.json > .venv/previous.json
.venv/bin/python scripts/translations.py --diff .venv/previous.json
```

2. 重点检查参数变化（如移除 `$platform`）以及宿主保留键变动（必要时同步更新 `scripts/test_translations.py` 中的断言）。
3. 更新受影响的官方语言包并递增补丁版本，确认相对 Plinth 内置 `en-US` 目录无未知键、无参数不匹配后再合入发布。
