# Orchestration Project Template

A modular, language-agnostic project template implementing a decoupled **Pure Coordinator** multi-wave orchestration workflow across AI coding agents (OpenCode, Antigravity, Gemini CLI, Claude Code, Codex, Pi, OMP, Kilo, Qoder, Mimo Code, Qwen Code, Amp, Droid, Aider, Freebuff) and terminal multiplexers (Herdr, Rex, Dactyl).

## Architecture

```text
orchestration-project-template/
├── AGENTS.md                           # Universal agent entry point (Codex, OpenCode, Pi, OMP, Kilo, etc.)
├── CLAUDE.md                           # Claude Code entry point (delegates to AGENTS.md)
├── GEMINI.md                           # Antigravity & Gemini CLI entry point (delegates to AGENTS.md)
├── PROJECT_PROFILE.md                  # Per-project configuration (stack, commands, execution mode)
├── .github/
│   ├── copilot-instructions.md         # GitHub Copilot entry point (delegates to AGENTS.md)
│   └── ISSUE_TEMPLATE/
│       └── backlog.md                  # Decoupled EARS + Gherkin feature/backlog issue template
├── scripts/
│   └── new-project.sh                  # Project generator (--preset <name>)
└── .opencode/
    ├── agents/                         # Concise, single-purpose agent definitions
    │   ├── coordinator.md              # Multi-wave orchestrator & back-arc controller
    │   ├── explorer.md                 # Read-only researcher & adversarial cross-examiner
    │   ├── implementer.md              # Idiomatic designer & code/test implementer
    │   └── gatekeeper.md               # OBSERVE-then-ANALYZE verification gate
    ├── rules/                          # Language-agnostic engineering standards
    │   ├── thinking-frameworks.md      # System Thinking (A, E, R) & Surface Thinking (C, V, N)
    │   ├── engineering-standards.md    # Pure core, zero stubs/suppressions, contract-first tests
    │   └── cli-tui-guidelines.md       # Loaded when PROJECT_TYPE is cli or tui
    ├── protocols/
    │   ├── multiplexer-loop.md         # Generic parallel worker + git worktree loop
    │   ├── multiplexers/               # Multiplexer adapters (herdr.md, rex.md, dactyl.md)
    │   └── workers/                    # AI coding agent adapters (freebuff, opencode, agy, gemini, claude, codex, pi, omp, kilo, qoder, mimo, qwen, amp, droid, aider, custom)
    └── presets/                        # Idiomatic stack presets (auto-discovered by new-project.sh)
        ├── generic.md
        ├── typescript.md
        ├── nextjs.md
        ├── go.md
        ├── rust.md
        ├── python.md
        ├── php.md
        ├── laravel.md
        ├── flutter.md
        ├── dotnet.md
        ├── blood.md
        └── bend.md
```

## Quick Start

```bash
./scripts/new-project.sh ../my-go-api --preset go
cd ../my-go-api
opencode
```

Or create a new repository directly from this GitHub template:

```bash
gh repo create my-app --template sonyarianto/orchestration-project-template
```

### Using with OpenCode (Recommended)
1. Press `Tab` to select the **`coordinator`** primary agent.
2. Discuss scope and features in **Phase 1**.
3. Send **`EXECUTE`** to start the automated **Phase 2** wave pipeline.

### Using with Other Agents or Multiplexers
- **Antigravity (`agy`), Gemini CLI, Codex, Claude Code, Pi, OMP, Kilo, Qoder, Mimo Code, Qwen Code, Amp, Droid, Aider:** Open the project directly—`AGENTS.md`, `GEMINI.md`, and `CLAUDE.md` automatically load `PROJECT_PROFILE.md`, `.opencode/rules/`, and the `coordinator` workflow.
- **Parallel Multiplexer Workers (Herdr / Rex / Dactyl):** Set `EXECUTION_MODE: multiplexer-worker`, `MULTIPLEXER`, and `WORKER_AGENT` in `PROJECT_PROFILE.md`.
