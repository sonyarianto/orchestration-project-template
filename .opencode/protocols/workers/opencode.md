# Worker Adapter: OpenCode CLI

- **TYPE:** Interactive / CLI coding agent
- **LAUNCH_CMD:** `opencode <WORKDIR>`
- **MODEL_NOTE:** Model is selected via OpenCode configuration (`opencode.json` or `/models`).
- **COMPLETION_SIGNAL:** Require the prompt to instruct OpenCode to write `.opencode/results/<node-id>.md` when finished.
