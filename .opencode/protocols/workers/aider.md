# Worker Adapter: Aider

- **TYPE:** Headless or interactive CLI coding agent
- **LAUNCH_CMD (interactive):** `aider --read AGENTS.md` (inside `<WORKDIR>`)
- **HEADLESS_CMD (preferred when non-interactive):** `aider --read AGENTS.md --yes --message "<prompt>"`
- **MODEL_NOTE:** Specify model via `--model <model>` or `.aider.conf.yml`.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
