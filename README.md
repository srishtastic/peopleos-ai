# PeopleOS AI

PeopleOS AI is an agentic HR analytics platform built as a personal AI and data
engineering learning project. It combines a data platform (warehouse, PySpark,
Airflow) with an AI layer (RAG, LangGraph agents, MCP tools) to answer HR
questions over safe, synthetic workforce data.

## Purpose

The project has two goals:

- **Build a working product:** an HR assistant that can answer policy questions,
  report trusted workforce metrics, and run forecasts and scenarios through a
  chat and dashboard interface.
- **Learn the reasoning behind each choice:** every component is built so it runs
  alone, has its own tests, and exposes one clear interface. Components are
  connected only after each one is done. Design decisions and the alternatives
  considered are recorded in [`docs/decisions/`](docs/decisions/).

All data is synthetic. No real employee or company data is used.

## Technologies

| Area | Technology |
|---|---|
| Language and tooling | Python, uv, pytest, Ruff |
| Environment | Docker, Docker Compose |
| Data platform | PostgreSQL, PySpark (Bronze/Silver/Gold), Apache Airflow |
| Knowledge and AI | RAG, semantic metrics layer, knowledge graph, forecasting |
| Agents and tools | LangGraph, Model Context Protocol (MCP) |
| Interface | FastAPI, Streamlit |

The project is being built in stages. Currently in place: the repository
structure, Python packaging with uv, pytest, Ruff, and a PostgreSQL service in
Docker Compose. The rest of the table is planned.

## Requirements

- Python **3.11 or newer**
- [uv](https://docs.astral.sh/uv/)
- Docker with Docker Compose (only needed to run the database)

## Getting started

### 1. Configure your private package index

Dependencies are installed only from a private package index, never from public
PyPI. Before installing anything:

1. Copy `uv.toml.example` to `uv.toml` and replace the placeholder URL with your
   index URL. `uv.toml` is ignored by Git, so the URL stays local.
2. Authenticate without putting credentials in the file:

   ```bash
   uv auth login <your-index-url> --username <your-username>
   ```

   uv prompts for the password or token.

**Don't run `uv sync` or `uv run` without `--no-sync` until `uv.toml` is in
place.** Without it, uv falls back to public PyPI.

### 2. Install dependencies

```bash
make install    # or: uv sync
```

`make install` stops with an error if `uv.toml` has no private default index.
It creates a `.venv` virtual environment and installs the project and its
development tools (pytest, pytest-cov, Ruff).

If uv is installed with pip but the `uv` command isn't found, use
`python -m uv` instead, for example `python -m uv sync`. With make, pass it as
`make install UV="python -m uv"`.

All other commands below use `uv run --no-sync`, so they only use what's
already installed and never download packages.

### 3. Enable the pre-commit hook

```bash
make hooks    # or: git config core.hooksPath .githooks
```

Before each commit, the hook runs Ruff lint and format checks and blocks the
commit if they fail. Run `make format` to fix formatting.

### 4. Configure environment variables

Copy `.env.example` to `.env` and fill in your local values. Docker Compose
requires `POSTGRES_USER`, `POSTGRES_PASSWORD`, and `POSTGRES_DB`. Never commit
`.env` or put real credentials in `.env.example`.

### 5. Start the database (optional)

```bash
make up      # or: docker compose up -d
make down    # stops containers; data is kept in a volume
```

PostgreSQL is available at `127.0.0.1:5433`.

## Running tests

```bash
make test    # or: uv run --no-sync pytest
```

Add `-v` to list each test (`uv run --no-sync pytest -v`). A coverage report is
written to `htmlcov/`.

To lint the code:

```bash
make lint    # or: uv run --no-sync ruff check . && uv run --no-sync ruff format --check .
```

Run `make help` to list all commands. `make` isn't included with Windows; there,
use the uv commands shown next to each target.

## Private package indexes

The private index is configured in a local `uv.toml` (see step 1), without
embedding credentials. Both `uv.toml` and `uv.lock` are kept out of Git because
they can contain private registry URLs. Only the placeholder `uv.toml.example`
is committed.

## Project structure

| Path | Contents |
|---|---|
| `src/peopleos/` | Application code |
| `tests/` | Automated tests |
| `data/synthetic/` | Synthetic datasets only |
| `infrastructure/docker/` | Docker build files |
| `docs/architecture/` | How the system fits together |
| `docs/decisions/` | Architecture decision records |
| `docs/learning/` | Learning notes and guides |
| `.github/workflows/` | CI workflows |
| `.githooks/` | Git pre-commit hook |
| `Makefile` | Shortcuts for install, test, lint, and database commands |
