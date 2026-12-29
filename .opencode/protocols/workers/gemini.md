# Worker Adapter: Gemini CLI

- **TYPE:** Headless or interactive CLI coding agent
- **LAUNCH_CMD (interactive):** `gemini` (inside `<WORKDIR>`)
- **HEADLESS_CMD (preferred when non-interactive):** `gemini -p "<prompt>" --output-format json`
- **MODEL_NOTE:** Reads `GEMINI.md` and `AGENTS.md` automatically.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
