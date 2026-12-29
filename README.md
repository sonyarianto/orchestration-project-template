# Project Template (Decoupled OpenCode + Herdr Coordinator)

Template proyek yang modular, bahasa-agnostik, dan terpisah rapi antara konfigurasi proyek, standar engineering, protokol eksekusi, dan definisi agent.

## Arsitektur Template

```text
orchestration-project-template/
├── PROJECT_PROFILE.md                  # Konfigurasi per proyek (stack, commands, mode)
├── scripts/
│   └── new-project.sh                  # Generator proyek baru (--preset generic|typescript|go|rust|python)
└── .opencode/
    ├── agents/                         # Ringkas & single-purpose
    │   ├── coordinator.md              # Orkestrator wave & back-arc
    │   ├── explorer.md                 # Riset & cross-examine (read-only)
    │   ├── implementer.md              # Desain & implementasi
    │   └── gatekeeper.md               # Verifikasi OBSERVE-then-ANALYZE
    ├── rules/                          # Standar lintas bahasa (dipakai implementer & gatekeeper)
    │   ├── thinking-frameworks.md      # System Thinking (A,E,R) & Surface Thinking (C,V,N)
    │   ├── engineering-standards.md    # Pure core, no stubs, no suppressions, contract tests
    │   └── cli-tui-guidelines.md       # Aturan khusus CLI/TUI (dimuat jika PROJECT_TYPE cli/tui)
    ├── protocols/
    │   ├── multiplexer-loop.md         # Alur umum worker paralel + git worktree
    │   ├── multiplexers/               # Adapter multiplexer (herdr.md, rex.md)
    │   └── workers/                    # Adapter AI coding agent (freebuff.md, opencode.md)
    └── presets/                        # Konvensi idiomatik per bahasa (auto-discovered oleh new-project.sh)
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
        └── blood.md
```

## Cara Pakai

```bash
./scripts/new-project.sh ../my-go-api --preset go
cd ../my-go-api
opencode
```

Di OpenCode, tekan `Tab` untuk memilih **`coordinator`**, diskusikan fitur di Phase 1, lalu ketik **`EXECUTE`**.
