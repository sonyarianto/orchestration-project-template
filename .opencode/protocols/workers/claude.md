# Worker Adapter: Claude Code

- **TYPE:** Headless or interactive CLI coding agent
- **LAUNCH_CMD (interactive):** `claude` (inside `<WORKDIR>`)
- **HEADLESS_CMD (preferred when non-interactive):** `claude -p "<prompt>"`
- **MODEL_NOTE:** Configure model via `--model <model>` or Claude Code settings.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
