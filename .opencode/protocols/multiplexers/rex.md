# Multiplexer Adapter: Rex

- **WORKTREE_CREATE:** `git worktree add .worktrees/<node-id> -b feat/<node-id>`
- **SPAWN:** `rex split` or `rex run -- <LAUNCH_CMD>`
- **SEND:** `rex send "<prompt>"` followed by `rex send-key Enter`
- **WAIT:** `rex wait` (or poll `rex capture` + `.opencode/results/<node-id>.md`)
- **READ:** `rex capture`
- **CLOSE:** `rex kill` (for the worker block/session)
