# CommodityTrade

Enterprise product, domain, functional, architecture, security, infrastructure, quality, and governance specifications for a global commodity trading and procurement platform.

This repository is usable immediately as a normal Markdown documentation repository. **MkDocs Material is optional** and is included as an additional searchable web portal.

## Start Here

- [Complete documentation index](docs/README.md)
- [Module catalogue](docs/modules/README.md)
- [Implementation recommendations](docs/recommendations/README.md)
- [Architecture guide](docs/architecture/README.md)
- [Contributing guide](CONTRIBUTING.md)
- [Repository setup and publishing](REPOSITORY_SETUP.md)

## Content

- 28 numbered enterprise specification modules
- 28 separate implementation-recommendation documents
- Architecture and trade lifecycle diagrams
- Retained source and reference documents
- Documentation standards and manifest
- Optional MkDocs Material portal
- Optional GitHub Pages deployment workflow

## Repository Structure

```text
.github/workflows/   Optional GitHub Pages deployment
diagrams/            Standalone Mermaid diagrams
docs/
  modules/           28 numbered product and architecture modules
  recommendations/   one implementation recommendation per module
  product/           retained source documents
  architecture/      cross-cutting architecture guidance
  appendices/        standards and retained source material
scripts/              repository publishing helpers
mkdocs.yml            optional portal configuration
requirements-docs.txt optional documentation dependencies
```

## Use as Plain Markdown

Browse from [`docs/README.md`](docs/README.md). GitHub renders all Markdown files and Mermaid diagrams directly, so no additional tooling is required.

## Publish to GitHub

From the extracted repository directory:

```bash
git init
git add .
git commit -m "Initial CommodityTrade enterprise specification"
git branch -M main
git remote add origin https://github.com/Coderz123/CommodityTrade.git
git push -u origin main
```

Shell and PowerShell publishing helpers are also included under `scripts/`.

## Optional MkDocs Portal

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements-docs.txt
mkdocs serve
```

Open `http://127.0.0.1:8000`.

For a strict production build:

```bash
mkdocs build --strict
```

The generated site is written to `site/`. The optional workflow at `.github/workflows/docs.yml` can deploy it to GitHub Pages after **Settings → Pages → Source** is set to **GitHub Actions**.

## Documentation Model

Module specifications are normative. Recommendations are maintained separately so architecture choices, delivery sequencing, controls, metrics, and future extensions can evolve without rewriting the core requirements.
