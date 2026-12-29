# Multiplexer Adapter: Dactyl

Dactyl (`dactyl.fly`) runs on `dactyl-core` (Herdr base) with a Rex-compatible `dactyl` CLI.

- **WORKTREE_CREATE:** `git worktree add .worktrees/<node-id> -b feat/<node-id>`
- **SPAWN:** `dactyl split` or `dactyl run -- <LAUNCH_CMD>`
- **SEND:** `dactyl send "<prompt>"` followed by `dactyl send-key Enter`
- **WAIT:** `dactyl wait` (or poll `dactyl capture` + `.opencode/results/<node-id>.md`)
- **READ:** `dactyl capture`
- **CLOSE:** `dactyl kill` (for the worker block/session)
