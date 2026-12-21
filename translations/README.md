# Translate Plinth · 翻译 Plinth

The 12 official language packs live in [official/](../official/), covering every website language outside built-in Simplified Chinese and English. Plinth uses the same versioned packages for its extension catalog and offline builds. Contributions here reach both after review and release. No access to the application repository is needed.

12 个官方语言包只在本仓库维护（覆盖官网除内置简中与英文外的全部语种）。目录下载和桌面离线包共用同一版本的发布文件。修正一条翻译也欢迎，贡献者无需获取应用源码。

## Suggest one correction · 改一条译文

[Open a translation suggestion](https://github.com/DEEIX-AI/plinth-extensions/issues/new?template=translation.yml). Include the language, the screen or message ID, your wording and a brief reason. Remove private content from screenshots. Maintainers can group suggestions into one version.

可以直接[提交翻译建议](https://github.com/DEEIX-AI/plinth-extensions/issues/new?template=translation.yml)。写清语种、界面位置或消息 ID、建议用语和原因。截图请先移除私人内容。维护者可以将多条建议整理到一个版本中。

## Edit an official pack · 直接修改官方包

| Language | File |
| --- | --- |
| 日本語 | [ja-JP](../official/language-ja-JP/ui/main.ftl) |
| 한국어 | [ko-KR](../official/language-ko-KR/ui/main.ftl) |
| Deutsch | [de-DE](../official/language-de-DE/ui/main.ftl) |
| Français | [fr-FR](../official/language-fr-FR/ui/main.ftl) |
| 繁體中文 | [zh-TW](../official/language-zh-TW/ui/main.ftl) |
| Español | [es-ES](../official/language-es-ES/ui/main.ftl) |
| Português (Brasil) | [pt-BR](../official/language-pt-BR/ui/main.ftl) |
| Italiano | [it-IT](../official/language-it-IT/ui/main.ftl) |
| Nederlands | [nl-NL](../official/language-nl-NL/ui/main.ftl) |
| Polski | [pl-PL](../official/language-pl-PL/ui/main.ftl) |
| Svenska | [sv-SE](../official/language-sv-SE/ui/main.ftl) |
| हिन्दी | [hi-IN](../official/language-hi-IN/ui/main.ftl) |

1. Look up the ID in [baseline.json](baseline.json). Each entry gives the interface area, English and Simplified Chinese Fluent patterns, and exact variable names. The `plinth` field identifies the baseline version.
2. Edit the matching `ui/main.ftl`. Keep IDs and variables unchanged. Omit untranslated keys so the app falls back to English. Use the language’s own plural rules. References resolve within that pack. The host supplies `$platform`. Keys reserved for host confirmations are omitted.
3. Open a PR for one language. List the screens checked and any terms needing a second opinion. Increment the pack’s patch version in its `plugin.json` or ask a maintainer to do it on the PR before merge. A changed ZIP cannot reuse a published version. Leave the ID, generated baseline and index unchanged.

1. 在[翻译基准](baseline.json)里查 ID。`plinth` 表示基准版本。`domain` 是界面分组，`en-US` 和 `zh-CN` 是原文，`args` 列出需要保留的变量。
2. 修改对应的 `ui/main.ftl`。不改键名，不增删变量。暂未翻译的键留空缺，界面会回退到英文。按目标语处理复数。引用其他消息时需在同一个包中提供被引用的译文。`$platform` 由应用传入。仅供宿主确认框使用的键不在基准内。
3. 每个 PR 聚焦一个语种，注明验收界面和需要复核的术语。在对应 `plugin.json` 递增补丁版本，或请维护者在合并前处理。内容变化后不能沿用已发布版本。保留 ID，不改基准和目录索引。独立语言包走[登记流程](../CONTRIBUTING.md)。

### Example · 示例

If an entry has `referenceOnly` set to `true`, include it with a message that uses it. For example, `terminal-error-position` uses `{ common-key-enter }` to show the platform’s Enter key.

标有 `referenceOnly` 的词条只在其他消息引用时显示。请把它和引用它的消息一起翻译。例如 `terminal-error-position` 通过 `{ common-key-enter }` 显示系统对应的回车键名称。

```ftl
settings-updates-found = La version { $version } est disponible
workspace-find-count = { $count ->
    [one] { $count }{ $more } occurrence
   *[other] { $count }{ $more } occurrences
    }
```

Check the find bar with zero, one and several matches. Keep `$more` even if it is empty in your screenshot.

在查找栏分别试零个、一个和多个结果。截图中即使没有显示更多结果的标记，也要保留 `$more`。

## Check locally · 本地检查

Run these commands from the repository root with Python 3.11 or newer. On Windows, use `.venv\Scripts\python.exe` in place of `.venv/bin/python`. Use `--coverage` to choose an interface area, then `--missing` to see its untranslated messages in English and Chinese.

在仓库根目录使用 Python 3.11 或更新版本运行。`--coverage` 按界面分组列出已翻译和缺失的条数。选一个分组，用 `--missing` 查看待翻译的中英文原文。下面以法语设置页为例。

```sh
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r translations/requirements.txt
.venv/bin/python scripts/translations.py --coverage
.venv/bin/python scripts/translations.py --locale fr-FR --missing settings
```

The checker counts public messages. The desktop coverage indicator counts all built-in messages, including host-only text. Passing checks verifies structure. Please also review meaning, clipped labels and fallback text in the desktop app.

检查器按开放键计数。桌面端沿用全部内置键作为分母，包含宿主保留文案。结构检查通过后，还要在桌面端检查语义、长文本截断和翻译缺失时的显示。

## Updating the baseline · 更新基准

Maintainers replace the generated baseline from a reviewed Plinth build. Compare two revisions and review the affected translations (especially changed variables and host-only key moves checked by `scripts/test_translations.py`) before packaging. Keep the old release ZIPs intact.

维护者使用已审核的 Plinth 构建导出基准。对比版本时先检查增删、参数变化和宿主保留键变动（如变化须同步更新 `scripts/test_translations.py`），复核受影响的译文，保留旧版本的发行包。

```sh
# From the Plinth repository (EXT points to plinth-extensions)
cargo run --locked -p plinth-i18n --example translation-baseline -- "$EXT/translations/baseline.json"

# From plinth-extensions
git show HEAD:translations/baseline.json > .venv/previous.json
.venv/bin/python scripts/translations.py --diff .venv/previous.json
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```
