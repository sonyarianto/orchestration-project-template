# Worker Adapter: Antigravity (`agy`)

- **TYPE:** Headless or interactive CLI coding agent
- **LAUNCH_CMD (interactive):** `agy` (inside `<WORKDIR>`)
- **HEADLESS_CMD (preferred when non-interactive):** `agy -p "<prompt>" --output-format json`
- **MODEL_NOTE:** Reads `GEMINI.md` and `AGENTS.md` automatically; override model/effort via `--model <model>` and `--effort <level>`.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
