# Preset: Blood (Experimental / Pre-Alpha)
- **LANGUAGE:** `Blood`
- **PACKAGE_MANAGER:** `blood`
- **BUILD_CMD:** `blood check`
- **LINT_CMD:** `none`
- **TEST_CMD:** `blood test`
- **IDIOMS:**
  - Declare explicit effects/services in function signatures so I/O dependencies can be swapped cleanly in tests.
  - Leverage property-based testing and built-in `verify` checks for domain invariants.
  - **Pre-alpha rule:** Syntax evolves quickly—Wave 1 (`explorer`) must inspect the installed `blood` toolchain and any local `AGENTS.md` / docs before Wave 3 (`design`).
