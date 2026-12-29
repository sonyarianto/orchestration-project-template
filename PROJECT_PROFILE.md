# Project Profile (Customize Per Project)

Edit this file before starting a new project. `coordinator` and all subagents read this file for toolchain commands, boundaries, and execution mode.

## Identity
- **PROJECT_NAME:** `<project-name>`
- **PROJECT_TYPE:** `<cli | tui | web-app | api-service | library | mobile>`
- **DESCRIPTION:** `<short project description>`

## Stack & Toolchain
- **LANGUAGE:** `<TypeScript / Go / Rust / Python / etc.>`
- **PACKAGE_MANAGER:** `<npm / pnpm / cargo / go / uv / composer / etc.>`
- **BUILD_CMD:** `<e.g. npm run build | cargo build | go build ./...>`
- **LINT_CMD:** `<e.g. npm run lint | cargo clippy | golangci-lint run>`
- **TEST_CMD:** `<e.g. npm test | cargo test | go test ./... | pytest>`

## Orchestration Mode
- **EXECUTION_MODE:** `opencode-subagents` <!-- options: opencode-subagents | multiplexer-worker -->
- **MULTIPLEXER:** `herdr` <!-- used when EXECUTION_MODE=multiplexer-worker: herdr | rex | dactyl -->
- **WORKER_AGENT:** `freebuff` <!-- used when EXECUTION_MODE=multiplexer-worker: freebuff | opencode | agy | gemini | claude | codex | pi | omp | kilo | qoder | mimo | qwen | amp | droid | aider | custom -->
- **WORKTREE_POLICY:** `parallel-only` <!-- options: parallel-only | always | never -->

## Boundaries & Rules
- **HAS_UI_SURFACE:** `false` <!-- set true to enable Surface Thinking (C, V, N) in design -->
- **DENY_READ:** `[.env*, secrets/, *.pem, *.key]`
- **REQUIRE_GIT_COMMIT_ON_PASS:** `false`
