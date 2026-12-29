# Worker Adapter: Freebuff

- **TYPE:** Interactive TUI agent
- **LAUNCH_CMD:** `freebuff --trust-agents --cwd <WORKDIR>`
- **MODEL_NOTE:** Freebuff reads its active model (e.g. `Glyph Cluster`) from `~/.config/manicode/settings.json`; set it once via the Freebuff model picker before running automated waves.
- **COMPLETION_SIGNAL:** Require the prompt to instruct Freebuff to write `.opencode/results/<node-id>.md` when finished.
