# Multiplexer Adapter: Herdr

- **WORKTREE_CREATE:** `herdr worktree create` (or `git worktree add .worktrees/<node-id> -b feat/<node-id>`)
- **SPAWN:** `herdr pane split` then `herdr pane run "<LAUNCH_CMD>"` (or `herdr agent start`)
- **SEND:** `herdr pane send-text "<prompt>"` followed by `herdr pane send-keys Enter` (or `herdr agent prompt`)
- **WAIT:** `herdr agent wait` or `herdr pane wait-output`
- **READ:** `herdr pane read` (or `herdr agent read`)
- **CLOSE:** `herdr pane close`
