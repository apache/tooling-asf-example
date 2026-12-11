# TODO: Automatically build the .PHONY line
# TODO: Add documentation
.PHONY: build commit install prek update-deps

build:
	uv build

commit:
	git add -A
	git commit
	git pull
	git push

install:
	uv pip install -e .

prek:
	git add -A
	PREK_SKIP=version uv run prek run --all-files

update-deps:
	uv lock --upgrade
	uv sync
