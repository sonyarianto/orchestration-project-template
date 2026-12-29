# CLI & TUI Guidelines

Apply this file when `PROJECT_TYPE` in `PROJECT_PROFILE.md` is `cli` or `tui`.

## 1. CLI Apps (`PROJECT_TYPE=cli`)
- **Stream separation:** Write structured/primary output to `stdout` (support `--json` when useful for piping); write errors, warnings, and progress spinners to `stderr`.
- **Deterministic exit codes:** `0` on success, non-zero on validation or runtime failure.
- **Non-interactive safety:** Detect `!isTTY` (piped stdin or CI) and support non-interactive flags (`--yes`, `--no-input`); never hang waiting for interactive prompts when stdin is not a TTY.
- **Subprocess verification:** `gatekeeper` must test real CLI invocations (checking `exitCode`, `stdout`, and `stderr`), not only domain unit tests.

## 2. TUI Apps (`PROJECT_TYPE=tui`)
- **Enable Surface Thinking:** Set `HAS_UI_SURFACE: true` in `PROJECT_PROFILE.md`.
- **Terminal Scope (Critical):** Any raw-mode or alternate-screen setup must guarantee terminal restoration on normal exit, errors/panics, and `SIGINT`/`SIGTERM`.
- **Layout & Resize:** Handle terminal resize events cleanly and define a clear void state when the viewport is below the minimum supported dimensions.
- **Focus & Keybindings:** Support explicit cancel/quit keys (`q`, `Esc`, `Ctrl+C`) and clean focus return when closing overlays/modals.
- **Headless Testability:** Decouple TUI state transitions/view rendering from the terminal driver so `gatekeeper` can verify key-event state machines and rendered output deterministically.
