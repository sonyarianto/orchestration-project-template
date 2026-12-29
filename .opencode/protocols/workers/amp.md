# Worker Adapter: Amp (Sourcegraph)

- **TYPE:** Interactive / CLI coding agent
- **LAUNCH_CMD:** `amp` (inside `<WORKDIR>`)
- **MODEL_NOTE:** Configure execution mode (`low`/`medium`/`high`/`ultra`) in Amp settings.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
