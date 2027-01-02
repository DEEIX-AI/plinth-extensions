# Contributing

## Official packages and author tools

Edit the [official packages](plugins/), translations or validation tools here. Include the target desktop version for translation changes. Keep [release records](releases/) generated.

Run the checks from the repository root with Python 3.11 or newer.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install --require-hashes -r translations/requirements.txt
.venv/bin/python scripts/translations.py
.venv/bin/python -m unittest discover -s scripts
.venv/bin/python scripts/catalog.py
```

Inspect the ZIPs under `dist/`. See the [release guide](docs/catalog.md) ([中文](docs/zh-CN/catalog.md)) for versioning and translation updates.

Community authors can follow the [author guide](https://github.com/DEEIX-AI/plinth-registry/blob/main/docs/quickstart.md) to publish their own ZIP and submit a listing.

本仓接收官方扩展、翻译和工具改动。社区作者请按[作者指南](https://github.com/DEEIX-AI/plinth-registry/blob/main/docs/zh-CN/quickstart.md)发布并登记。
