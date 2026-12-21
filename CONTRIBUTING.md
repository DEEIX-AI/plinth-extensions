# Publish an extension · 发布扩展

To improve an official language pack, use the [translation guide](translations/README.md). You can suggest one phrase without publishing your own package. The registry instructions below apply to independently maintained extensions. See the [catalog specification](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)) and [registration schema](schemas/registration.schema.json) for full constraints and review policy.

修正官方译文请走[翻译贡献流程](translations/README.md)，可以只提交一条措辞建议。下方登记流程适用于独立维护的扩展。完整约束与审核红线见[目录与审核规范](docs/zh-CN/catalog.md)和[登记 Schema](schemas/registration.schema.json)。

1. Start with a unique ID such as `writer.paper`. The prefix `plinth.` is reserved. Use strict JSON with the manifest named `plugin.json` at the root. See the [Quickstart guide](docs/quickstart.md) ([中文](docs/zh-CN/quickstart.md)), [warm-paper theme extension template](examples/plugins/warm-paper), and [French language pack](official/language-fr-FR) for package layouts.
2. Validate, pack, and test the ZIP locally — Python 3.11+ works without cloning Plinth or installing Rust. Attach the ZIP to a GitHub Release in your public repository. Include a README and license. Never include secrets, personal data or unrelated files.
3. Fork this repository. Submit **only** `registry/writer.paper.json` in a pull request. Replace the example values with real release metadata. Explain any process permissions. A maintainer checks authorship, compatibility, package contents and permission requests before merge.
4. To update, increment the version, publish a new asset and submit updated metadata. To withdraw, remove the entry by PR. Removing a listing does not uninstall local packages.

无需克隆 Plinth 源码或安装 Rust，可先看[快速上手指南](docs/zh-CN/quickstart.md)和 [warm-paper 主题扩展示例](examples/plugins/warm-paper)，直接用 `python3 scripts/check.py` 本地校验并打包。为扩展选择独立 ID，保留 `plinth.` 给官方。清单使用严格 JSON。先本地检查、打包并试装，再将 ZIP 作为附件发布到自己的公开 GitHub Release。在本仓库提交 PR，只添加对应的登记文件，说明用途、授权和所需权限。维护者确认仓库归属、兼容性、包内容和权限后合并。更新时递增版本并重新提交，撤下时提交删除登记的 PR。

```sh
# Zero-Rust check and reproducible pack (from plinth-extensions)
python3 scripts/check.py /path/to/paper --pack paper.zip

# Optional: full runtime / contrast check (from a Plinth source checkout)
cargo xtask plugin check paper
cargo xtask theme check paper --json

# Publish to GitHub Release
gh release create v1.0.0 paper.zip --repo OWNER/REPO --title "Paper 1.0.0" --generate-notes
```

## registry/writer.paper.json

```json
{
  "id": "writer.paper",
  "version": "1.0.0",
  "repository": "OWNER/REPO",
  "tag": "v1.0.0",
  "asset": "paper.zip",
  "sha256": "REPLACE_WITH_64_LOWERCASE_HEX_DIGITS",
  "minPlinth": "0.1.0-beta.5",
  "summary": {
    "en": "Paper icons for Markdown files.",
    "zh": "为 Markdown 文档提供纸张图标。"
  }
}
```

The catalog derives categories and requested permissions from the ZIP. One extension may appear in several categories. The host checks the Plinth minimum independently from the manifest's Winc compatibility field. Keep extensions under 20 MiB unpacked and 4096 entries. Do not use symlinks or hidden files. For interface translations include no program permissions. Process-permission extensions must invoke only user-installed local tools, avoid shell string interpolation and reserved host env overrides, and disclose required tools and licenses. Changing an existing extension's `repository` requires explicit maintainer review and confirmation from the original repository maintainer.

目录根据 ZIP 中的清单提取分类和权限。一个扩展可以属于多个分类。最低 Plinth 版本与清单的 Winc 兼容字段独立。解压后最多 20 MiB、4096 项，禁止符号链接和隐藏文件，界面语言包不能申请运行程序的权限。申请进程权限的扩展只能调用用户本机已安装程序，禁止 shell 字符串插值与覆盖宿主保留环境变量，并须如实披露依赖工具与许可证。变更已有扩展的 `repository` 须经原仓库维护者确认并由目录维护者人工审核。

## Maintainers

Review proposed changes against the author's release. Validate the manifest with Plinth CLI before merging. For official packages edit a folder in `official/` including its bilingual `listing.json`. The build excludes that listing from the ZIP. Run the tests and inspect the generated catalog. After merge, Actions verifies the public assets before updating the index. Retry failed publication with the Catalog workflow. Never overwrite a released version.
