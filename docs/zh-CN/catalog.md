# Plinth 官方扩展发布

[官方源码](../../plugins/)按包存放。每个目录的 `listing.json` 声明中英文简介和最低兼容版本。[发布记录](../../releases/)只包含已经发布且重新下载核验过的版本。客户端从 [plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 读取目录。

- 修改 ZIP 内容必须递增版本号。请勿手改发布记录，也不要覆盖历史附件。
- 普通合入仅发布符合最新稳定版要求的资源包。工作流用该版本的检查器验证 ZIP，语言包单独跟随稳定版标签。
- 商店每小时读取固定提交中的发布记录并校验变动附件。若附件尚不可用，保留上一份目录，修复后重跑对应工作流。

## 打包与归档约束

`scripts/catalog.py` 按下列规则检查官方发布包。

- 压缩包不超过 40 MiB，解压后不超过 20 MiB，最多 4,096 项。
- 根目录须有严格 JSON 格式的 `plugin.json`（禁止重复键、注释和尾随逗号），大小不超过 256 KiB。
- 仅允许未加密的 `STORED` 或 `DEFLATED` 条目，并通过 CRC 完整性检查。
- 禁止符号链接、隐藏文件（以 `.` 开头）、空路径段、反斜杠、冒号、以空格或点结尾的路径名，以及大小写冲突路径。
- 官方包构建会固定时间戳与文件权限，确保发行 ZIP 的 SHA-256 可复现。

各类扩展包结构要求：

| 类型 | 目录与文件要求 |
| --- | --- |
| 官方语言包（`localizations`） | `plugins/language-<BCP47>/` 内严格只包含 `plugin.json`、`listing.json`、`ui/main.ftl`。ID 须为 `plinth.locale-<tag_lower>`，仅声明单个 `localizations` 贡献且不含权限声明。 |
| 主题包（`themes`、`styleOverlays`） | 应包含 `theme.toml`（或 JSONC 主题 / 样式覆盖层 TOML）、`README.md` 与 `LICENSE`（保留上游配色/字体许可证），建议附带 `cover.webp`。提供 `frame`、`card`、`text`、`text_muted`/`textMuted`、`accent`、`selection` 六个纯 RGB 十六进制色时，目录会自动生成 `themePreview`。 |
| 图标主题（`iconThemes`） | 应包含 `README.md`、`LICENSE`、图标映射 JSON 以及清单引用的全部 PNG/SVG 资源文件。 |

`plugins/<目录>/listing.json` 不会被打入发行 ZIP。

## 身份、版本与兼容性

- 扩展 ID 须匹配 `^[a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)+$`，最长 80 个字符。
- `plinth.*` 前缀与仓库 `DEEIX-AI/plinth-extensions` 保留给官方扩展。
- 语言包之外的官方扩展采用严格三段式 SemVer（`MAJOR.MINOR.PATCH`）。只要包内容字节发生变化就必须递增版本；禁止版本回退或覆盖已发布的 GitHub Release 附件。
- `minPlinth`（默认 `0.1.0-beta.5`）声明最低兼容 Plinth 版本。模板与面板须显式填写 `minPlinth`，选择经过试装并支持该功能的正式版本，且须为 0.1.5 或更高版本。
- 提供界面图标时，用 `--min-plinth` 指定已验证的 0.1.5 或更高版本。在 `defaults`、`light` 或 `dark` 内加入 `"uiIcons": { "search": "search.svg" }` 即可替换搜索图标，将 SVG 放在映射文件旁。仅提供文件图标的包保留原有兼容范围。
- 目录最多收录 1,000 个扩展，ID 必须唯一。分类由清单 `contributes` 自动推导：`themes` / `styleOverlays` → `themes`、`iconThemes` → `icons`、`localizations` → `languages`、`templates` / `panels` → `templates`。

## 安全与纯资源策略

Plinth 扩展统一为**声明式纯资源包**（`themes`、`styleOverlays`、`iconThemes`、`localizations`、`templates`、`panels`）：

1. **不支持可执行代码或进程权限。** 任何声明命令、工具、代码片段或非空 `permissions` 的包都会被目录校验与桌面端拒绝。
2. **语言包须独立打包。** 含 `localizations` 的扩展包只能包含单个语言声明，不得混用其他贡献类型。
3. **禁止夹带密钥或隐私数据。** 严禁包含令牌、私钥或个人数据，并须在 `LICENSE` 中完整保留上游配色、图标和字体许可证。

自动化检查（`catalog.py`、`translations.py`、`unittest`）仅验证结构与摘要，不代表扩展已通过授权合规认定。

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
4. 从 Plinth `0.1.3` 起，保留所有官方语言包的原有 ID。用目标正式版标签运行 `python3 scripts/language_release.py v0.1.6`，将所有语言包的版本、基准版本和 `listing.json` 的 `minPlinth` 统一到该版本。
5. 在主程序发布前合入译文。普通合并会保留线上语言包。Plinth 正式版验证通过后会触发 Catalog，插件仓库每小时也会检查最新正式版是否缺包。公开文案相同时，流程会自动同步版本。文案或参数有变化时，须先更新基准和译文再重试。
6. 仅修订当前正式版译文时，运行 `python3 scripts/language_release.py v0.1.6 --revision 1` 生成 `0.1.6+rev.1`，后续修订依次递增。合入后在 `main` 上运行 Catalog，`release_tag` 填原正式版标签。发版失败可用同样方式重试。所有 ZIP 均通过哈希核验后才会写入发布记录。

每个扩展 ID 在目录里只占一项。`languageHistory` 为从 0.1.3 开始的每个历史正式版保留最后一次修订的版本和 SHA-256。客户端首次安装和更新都只选主程序对应版本。更早的客户端可继续用已装的包，或手动安装历史 ZIP。直接安装 ZIP 不经过目录选版。
