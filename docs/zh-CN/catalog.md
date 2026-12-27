# Plinth 扩展目录与审核规范

[English](../catalog.md) · 简体中文

本文档定义 `plinth-extensions` 目录的包结构、校验规则、纯资源安全策略、生命周期治理以及维护者发布流程。清单与主题字段说明见[快速上手](quickstart.md)、[扩展开发指南](plugins.md)、[主题清单 v1](themes.md)，以及已同步在本仓的 [plugin.schema.json](../../schemas/plugin.schema.json) 与 [theme-v1.schema.json](../../schemas/theme-v1.schema.json)。

## 仓库目录与 Schema

| 路径 | 用途 |
| --- | --- |
| `official/` | 由本仓库构建和发布的官方扩展包 |
| `registry/` | 社区扩展登记文件（`<id>.json`），指向公开 GitHub Release |
| `schemas/` | 目录元数据与索引的 JSON Schema（Draft 2020-12） |
| `translations/` | 开放 Fluent 词条基准（`baseline.json`）与校验依赖 |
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
| 官方语言包（`localizations`） | `official/language-<BCP47>/` 内严格只包含 `plugin.json`、`listing.json`、`ui/main.ftl`。ID 须为 `plinth.locale-<tag_lower>`，仅声明单个 `localizations` 贡献且不含权限声明。 |
| 主题包（`themes`、`styleOverlays`） | 应包含 `theme.toml`（或 JSONC 主题 / 样式覆盖层 TOML）、`README.md` 与 `LICENSE`（保留上游配色/字体许可证），建议附带 `cover.webp`。提供 `frame`、`card`、`text`、`text_muted`/`textMuted`、`accent`、`selection` 六个纯 RGB 十六进制色时，目录会自动生成 `themePreview`。 |
| 文件图标主题（`iconThemes`） | 应包含 `README.md`、`LICENSE`、图标映射 JSON 以及清单引用的全部 PNG/SVG 资源文件。 |

`official/<目录>/listing.json` 不会被打入发行 ZIP。

## 身份、版本与兼容性

- 扩展 ID 须匹配 `^[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+$`，最长 80 个字符。
- `plinth.*` 前缀与仓库 `DEEIX-AI/plinth-extensions` 保留给官方扩展。
- 社区登记文件名必须为 `<id>.json`。ZIP 内清单的 `id`、`version` 以及 SHA-256 必须与登记文件完全一致。
- 社区扩展及语言包之外的官方扩展采用严格三段式 SemVer（`MAJOR.MINOR.PATCH`）。只要包内容字节发生变化就必须递增版本；禁止版本回退或覆盖已发布的 GitHub Release 附件。
- `minPlinth`（默认 `0.1.0-beta.5`）声明最低兼容 Plinth 版本。
- 目录最多收录 1,000 个扩展，ID 必须唯一。分类由清单 `contributes` 自动推导：`themes` / `styleOverlays` → `themes`、`iconThemes` → `icons`、`localizations` → `languages`。

## 安全与纯资源策略

Plinth 扩展统一为**声明式纯资源包**（`themes`、`styleOverlays`、`iconThemes`、`localizations`）：

1. **不支持可执行代码或进程权限。** 任何声明命令、工具、代码片段或非空 `permissions` 的包都会被目录校验与桌面端拒绝。
2. **语言包须独立打包。** 含 `localizations` 的扩展包只能包含单个语言声明，不得混用其他贡献类型。
3. **禁止夹带密钥或隐私数据。** 严禁包含令牌、私钥或个人数据，并须在 `LICENSE` 中完整保留上游配色、图标和字体许可证。

自动化检查（`catalog.py`、`translations.py`、`unittest`）仅验证结构与摘要，不代表扩展已通过授权合规认定。

## 生命周期与治理规则

- **首次提交**：Fork 本仓库，仅提交 `registry/<id>.json` 的 PR，不要修改 `index.json`。
- **版本更新**：递增 `version`，在公开仓库发布新 Release 附件，再提交 PR 更新 `registry/<id>.json`。
- **主动撤下**：通过 PR 删除 `registry/<id>.json` 并说明原因。撤下仅停止新发现与更新提示，不会卸载用户本机已安装的副本。
- **弃用与替代**：建议在撤下前或同时，在扩展仓库 `README.md` 与 Release 说明中标明弃用状态和替代方案。
- **安全紧急下架**：若扩展存在恶意内容、侵权或危及宿主安全，维护者可直接移除登记并在对应 Issue/PR 中留档说明。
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
4. 除官方语言包外，扩展合入 `main` 后，`.github/workflows/catalog.yml` 会依次执行 `validate` 和 `publish`，为新版本创建 GitHub Release、核验所有已发布 ZIP 的 SHA-256，并自动提交刷新后的 `index.json`。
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

2. 重点检查参数变化以及宿主保留键变动（必要时同步更新 `scripts/test_translations.py` 中的断言）。
3. 更新译文，确认相对 Plinth 内置 `en-US` 目录无未知键、无参数不匹配。
4. 从 Plinth `0.1.3` 起，保留所有官方语言包的原有 ID。用目标正式版标签运行 `python3 scripts/language_release.py v0.1.3`，将所有语言包的版本、基准版本和 `listing.json` 的 `minPlinth` 统一到该版本。
5. 在主程序发布前合入译文。普通合并会保留线上语言包。Plinth 正式版验证通过后会触发 Catalog，插件仓库每小时也会检查最新正式版是否缺包。公开文案相同时，流程会自动同步版本。文案或参数有变化时，须先更新基准和译文再重试。
6. 仅修订当前正式版译文时，运行 `python3 scripts/language_release.py v0.1.3 --revision 1` 生成 `0.1.3+rev.1`，后续修订依次递增。合入后在 `main` 上运行 Catalog，`release_tag` 填原正式版标签。发版失败可用同样方式重试。所有 ZIP 均通过哈希核验后才会更新索引。

每个扩展 ID 在目录里只占一项。`languageHistory` 为从 0.1.3 开始的每个历史正式版保留最后一次修订的版本和 SHA-256。客户端首次安装和更新都只选主程序对应版本。更早的客户端可继续用已装的包，或手动安装历史 ZIP。直接安装 ZIP 不经过目录选版。

德语、法语、日语、韩语曾使用 `0.3.0` 至 `0.3.2`。客户端仅对仍带有旧 WinC 清单标记的这四个包执行迁移。新标签使用 `<id>-plinth-v0.1.3` 或 `<id>-plinth-v0.1.3-r1`，保留所有旧标签和附件。
