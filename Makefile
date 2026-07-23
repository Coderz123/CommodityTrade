.PHONY: docs-serve docs-build docs-clean

docs-serve:
	mkdocs serve

docs-build:
	mkdocs build --strict

docs-clean:
	rm -rf site
