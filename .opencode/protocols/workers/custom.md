# Worker Adapter: Custom CLI / TUI Agent

- **TYPE:** Generic CLI/TUI coding agent
- **LAUNCH_CMD:** `<custom-agent-command>` (inside `<WORKDIR>`)
- **MODEL_NOTE:** Replace `<custom-agent-command>` with your agent binary and flags.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
