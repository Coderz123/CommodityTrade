# Repository Setup and Publishing

## 1. Extract the archive

Extract the ZIP and open a terminal in the `CommodityTrade` directory.

## 2. Initialize Git

```bash
git init
git add .
git commit -m "Initial CommodityTrade enterprise specification"
git branch -M main
```

## 3. Connect the GitHub repository

```bash
git remote add origin https://github.com/Coderz123/CommodityTrade.git
git push -u origin main
```

If `origin` already exists:

```bash
git remote set-url origin https://github.com/Coderz123/CommodityTrade.git
git push -u origin main
```

## 4. Optional MkDocs setup

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements-docs.txt
mkdocs serve
```

## 5. Optional GitHub Pages deployment

1. Push the repository to GitHub.
2. Open **Settings → Pages**.
3. Select **GitHub Actions** as the source.
4. Push to `main`, or manually run the documentation workflow.

The workflow validates the MkDocs site using strict mode before deployment.

## Existing remote content

The target repository was empty when this package was prepared. If content has since been added, review it before force-pushing. Do not use `--force` unless you intentionally want to replace remote history.
