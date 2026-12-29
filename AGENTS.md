# Agent Instructions

This repository follows a decoupled multi-wave orchestration structure.

Before planning, editing, or verifying code, read:
1. `PROJECT_PROFILE.md` — Stack, build/lint/test commands, execution mode, and boundaries.
2. `.opencode/rules/thinking-frameworks.md` — System Thinking (`A, E, R`) and Surface Thinking (`C, V, N`).
3. `.opencode/rules/engineering-standards.md` — Pure core / thin shell, zero stubs/suppressions, contract-first tests.
4. `.opencode/rules/cli-tui-guidelines.md` — Required when `PROJECT_TYPE` is `cli` or `tui`.

## Orchestration Workflow
- If running as the primary coordinator (e.g., OpenCode `coordinator`, Codex, Claude Code, Pi, OMP, Kilo, Qoder, or Mimo Code), follow `.opencode/agents/coordinator.md` (Phase 1 discussion -> `EXECUTE` -> 5-wave pipeline with gate verification).
- When a task/issue includes **EARS** requirements or **Gherkin** scenarios (see `.github/ISSUE_TEMPLATE/backlog.md`), map them directly into Wave 3 invariants and Wave 4/5 acceptance tests.
- Never bypass `BUILD_CMD`, `LINT_CMD`, or `TEST_CMD` defined in `PROJECT_PROFILE.md`.
- Never read paths listed in `DENY_READ` (`.env*`, `secrets/`, `*.pem`, `*.key`).
