# Worker Adapter: OpenAI Codex CLI

- **TYPE:** Headless or interactive CLI coding agent
- **LAUNCH_CMD (interactive):** `codex -C <WORKDIR>`
- **HEADLESS_CMD (preferred when non-interactive):** `codex exec -C <WORKDIR> "<prompt>"`
- **MODEL_NOTE:** Reads `AGENTS.md` automatically; configure model via `--model <model>` or `~/.codex/config.toml`.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
