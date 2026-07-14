# financial-forecast

A Claude skill that walks someone through building a 12-month startup financial forecast and produces a live Excel workbook (`financial-forecast.xlsx`) with the assumptions colour-coded and every downstream cell driven by formulas.

The substance of the skill (interview flow, model structure, block layout, conventions) lives in [`SKILL.md`](./SKILL.md). This file documents what you need installed before running it.

## Prerequisites

### 1. `uv` (required)

The skill builds the spreadsheet by **generating a short Python script itself** (`build_forecast.py` in the current working directory), then running it. The script depends on the `openpyxl` package, but to avoid touching your system Python it's invoked through [`uv`](https://docs.astral.sh/uv/), which runs Python scripts in an isolated, auto-managed cache instead of installing anything globally.

**Install `uv` once:**

```sh
# macOS (Homebrew)
brew install uv

# macOS / Linux (official installer)
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Verify with:

```sh
uv --version
```

**To uninstall later:** `brew uninstall uv`, or delete the binary at `~/.local/bin/uv` (and the cache at `~/.cache/uv/` if you want to fully clean up).

### 2. Python ≥ 3.10

`uv` can install and manage Python versions itself if needed (`uv python install 3.12`), so you don't strictly need a system Python — but most macOS installs already have one that's recent enough.

### Why `uv` and not `pip install openpyxl`?

`pip install` (any variant — `--user`, `--break-system-packages`, etc.) modifies your Python environment globally. This skill is run regularly across different projects and we don't want each run to drop packages into your system Python.

`uv` solves this by:

- Reading dependency declarations from a [PEP 723](https://peps.python.org/pep-0723/) header inside the build script itself.
- Caching downloaded wheels in `~/.cache/uv/` (shared across all scripts that need them).
- Creating an isolated environment per dependency set, reused on subsequent runs.
- Leaving zero footprint inside your project directory.

First run downloads `openpyxl` (a few hundred KB). Every subsequent run is near-instant.

## What the skill does not require

- No `pip install` of anything.
- No `.venv/` inside the project directory.
- No persistent Python environment maintenance.

If `uv` is not installed when the skill runs, it will stop and ask you to install it rather than silently falling back to `pip`.

## How the build runs

The skill doesn't write the spreadsheet by hand — it generates the Python that does, then runs it. Expect to see two phases:

1. **Build.** The skill writes `build_forecast.py` to the working directory (with a PEP 723 header declaring `openpyxl` as its only dependency) and runs it via `uv run build_forecast.py`. The script constructs the workbook block-by-block from the assumptions collected during the interview.
2. **Sanity check.** The skill then writes a short throwaway verification script (to a scratch path, not the project), uses it to load the workbook back and check the structural contract (formulas where they should be, assumption colours intact, totals reconciling), and deletes the script when done.

`build_forecast.py` stays in the working directory as a build artefact — keep it if you want to tweak assumptions in code and rebuild, or delete it. The persistent output is the workbook.

## Output

Running the skill produces these files in the current working directory:

- `financial-forecast.xlsx` — the live workbook. Coloured cells are editable assumptions; white cells are formulas; total rows have a thin black top border. Change any coloured cell and the model recalculates.
- `build_forecast.py` — the generator script the skill wrote and ran (kept as a build artefact; safe to delete).

No verification / sanity-check scripts are left behind, and no markdown companion file is generated. The xlsx is the single source of truth.

## Reference costs

A `reference-costs.csv` file sits alongside `SKILL.md` containing a baseline of staff salaries, software subscriptions, finance, legal, insurance, and workspace costs. When using the skill, point it at this file if you want a base set of operating expenses to start from, then adjust the assumption cells to match your business.
