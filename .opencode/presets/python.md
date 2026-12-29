# Preset: Python (uv)
- **LANGUAGE:** `Python 3.12+`
- **PACKAGE_MANAGER:** `uv`
- **BUILD_CMD:** `uv run ruff check .`
- **LINT_CMD:** `uv run mypy .`
- **TEST_CMD:** `uv run pytest`
- **IDIOMS:**
  - Frozen `@dataclass(frozen=True)` or Pydantic models at boundaries; `Protocol` for dependency inversion.
  - Explicit typed errors or `Result` patterns; avoid bare `except:` clauses.
  - Keep `src/<pkg>/domain/` free of framework imports (FastAPI/CLI/ORM).
