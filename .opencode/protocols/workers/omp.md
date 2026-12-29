# Worker Adapter: OMP (Oh-My-Pi)

- **TYPE:** Interactive CLI coding agent
- **LAUNCH_CMD:** `omp` (inside `<WORKDIR>`)
- **MODEL_NOTE:** Reads `AGENTS.md` automatically; switch models via `/switch` or OMP config.
- **COMPLETION_SIGNAL:** Instruct the worker to write `.opencode/results/<node-id>.md` upon completion.
