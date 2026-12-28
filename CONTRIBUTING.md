# Contributing

## Official packages and author tools

This repository maintains the [official packages](official/), [examples](examples/), translations, and author tools. Open a pull request here for changes to those files. Keep the published `index.json` unchanged. For a translation change, include the locale and target desktop version.

Run the checks from the repository root with Python 3.11 or newer.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r translations/requirements.txt
.venv/bin/python scripts/translations.py
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```

Check `dist/index.json` and the ZIPs locally. See the [official release guide](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)) for versioning, translation revisions and release verification.

## Community extensions

1. Follow the [quickstart](docs/quickstart.md) ([中文](docs/zh-CN/quickstart.md)). Choose a unique ID outside the reserved `plinth.*` namespace.
2. Run `python3 scripts/check.py /path/to/extension --pack extension.zip` and test the ZIP in Plinth. Preserve upstream licenses and exclude credentials, personal data, and unrelated files.
3. Attach the ZIP to a public GitHub Release in your own repository.
4. Submit the generated registration to [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry). That repository handles updates and withdrawals too.

本仓库接收官方扩展、翻译、示例和作者工具的改动。社区作者请先按[快速上手](docs/zh-CN/quickstart.md)打包并在自己的公开仓库发布 ZIP，再向 [DEEIX-AI/plinth-registry](https://github.com/DEEIX-AI/plinth-registry) 提交登记、更新或撤下申请。
