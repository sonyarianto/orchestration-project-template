# Multiplexer Worker Loop

Use this loop when `EXECUTION_MODE=multiplexer-worker` in `PROJECT_PROFILE.md`.
Load the matching adapters:
- Multiplexer adapter: `.opencode/protocols/multiplexers/<MULTIPLEXER>.md`
- Worker adapter: `.opencode/protocols/workers/<WORKER_AGENT>.md`

## 1. Single / Sequential Worker
- Run in the main workspace without creating a worktree (`WORKDIR=.`).

## 2. Parallel Workers (`>= 2` workers or `WORKTREE_POLICY=always`)
1. **Isolate:** Create one git worktree per `<node-id>`:
   `git worktree add .worktrees/<node-id> -b feat/<node-id>`
2. **Spawn:** Use the multiplexer `SPAWN` primitive to open a pane/block running the worker's `LAUNCH_CMD` in `<worktree-path>`.
3. **Dispatch:** Use the multiplexer `SEND` primitive to deliver the self-contained task prompt. Every prompt must instruct the worker to:
   - Implement only its assigned scope.
   - Write its completion summary (`STATUS`, `FILES_CHANGED`, `NOTES`) to `.opencode/results/<node-id>.md`.
   - Never merge branches itself.
4. **Await & Inspect:** Use the multiplexer `WAIT` / `READ` primitives until `.opencode/results/<node-id>.md` is written and `STATUS` is reported.
5. **Integrate (Coordinator Only):** Once all parallel workers finish, merge each `feat/<node-id>` branch into the base branch, resolve or flag conflicts, and clean up worktrees (`git worktree remove`) + panes (`CLOSE`) before Wave 5 (`gatekeeper`).
