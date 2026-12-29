# Project Profile (Customize Per Project)

Edit file ini sebelum memulai proyek baru. `coordinator` dan seluruh subagent membaca file ini sebagai acuan toolchain, gate, dan mode eksekusi.

## Identity
- **PROJECT_NAME:** `<nama-proyek>`
- **PROJECT_TYPE:** `<cli | tui | web-app | api-service | library | mobile>`
- **DESCRIPTION:** `<deskripsi singkat proyek>`

## Stack & Toolchain
- **LANGUAGE:** `<TypeScript / Go / Rust / Python / etc.>`
- **PACKAGE_MANAGER:** `<npm / pnpm / cargo / go / uv / etc.>`
- **BUILD_CMD:** `<contoh: npm run build | cargo build | go build ./...>`
- **LINT_CMD:** `<contoh: npm run lint | cargo clippy | golangci-lint run>`
- **TEST_CMD:** `<contoh: npm test | cargo test | go test ./... | pytest>`

## Orchestration Mode
- **EXECUTION_MODE:** `opencode-subagents` <!-- options: opencode-subagents | multiplexer-worker -->
- **MULTIPLEXER:** `herdr` <!-- used when EXECUTION_MODE=multiplexer-worker: herdr | rex -->
- **WORKER_AGENT:** `freebuff` <!-- used when EXECUTION_MODE=multiplexer-worker: freebuff | opencode -->
- **WORKTREE_POLICY:** `parallel-only` <!-- options: parallel-only | always | never -->

## Boundaries & Rules
- **HAS_UI_SURFACE:** `false` <!-- set true to enable Surface Thinking (C, V, N) in design -->
- **DENY_READ:** `[.env*, secrets/, *.pem, *.key]`
- **REQUIRE_GIT_COMMIT_ON_PASS:** `false`
