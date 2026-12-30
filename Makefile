UV ?= uv
# Never sync implicitly: only `make install` may download packages.
UV_RUN = $(UV) run --no-sync

.PHONY: help install up down test lint format hooks

help:
	@echo "make install  Install dependencies from the private index in uv.toml"
	@echo "make up       Start PostgreSQL with Docker Compose"
	@echo "make down     Stop containers (data volume is kept)"
	@echo "make test     Run the test suite"
	@echo "make lint     Run Ruff lint and format checks"
	@echo "make format   Format code with Ruff"
	@echo "make hooks    Enable the Git pre-commit hook"

install:
	@if ! grep -qsE '^[[:space:]]*default[[:space:]]*=[[:space:]]*true' uv.toml \
		|| grep -qs 'YOUR-PRIVATE-INDEX' uv.toml; then \
		echo "make install: no private index configured." >&2; \
		echo "Copy uv.toml.example to uv.toml and set your index URL first." >&2; \
		echo "This stops uv from falling back to public PyPI." >&2; \
		exit 1; \
	fi
	$(UV) sync

up:
	docker compose up -d

down:
	docker compose down

test:
	$(UV_RUN) pytest

lint:
	$(UV_RUN) ruff check .
	$(UV_RUN) ruff format --check .

format:
	$(UV_RUN) ruff format .
	$(UV_RUN) ruff check --fix .

hooks:
	git config core.hooksPath .githooks
	chmod +x .githooks/pre-commit
