# Thinking Frameworks

## 1. System Thinking (`X -> Graph -> Effect<A, E, R>`)
- **Shapes:** Define domain nouns, IDs, variants, and explicit error types before writing logic.
- **A (Happy Path):** Map the success data flow clearly across pure functions/modules.
- **E (Error Topology):** Treat expected errors as explicit typed values (`Result`, `(T, error)`, typed exceptions at boundaries). Never swallow errors silently.
- **R (Dependencies):** Inject I/O (clock, UUID, DB, filesystem, network) at boundaries so core domain logic stays pure and testable without heavy mocks.
- **Boundary:** Validate untrusted input at the entry edge (CLI args, HTTP, env, files); trust validated types inside.
- **Scope:** Ensure acquired resources (files, connections, locks) always release on success, error, or cancellation.

## 2. Surface Thinking (`Job -> Flow -> Surface<C, V, N>`) — when `HAS_UI_SURFACE=true`
- **C (Content/Flow):** Map screens/commands and user moves; avoid orphan states.
- **V (Void States):** Explicitly design `empty`, `loading`, `partial`, `error`, and `denied` states—never leave them as afterthoughts.
- **N (Needs):** Define preconditions required before a surface/action can exist (auth, selected item, valid input).
- **Attention Scope:** Overlays/modals/prompts must return focus cleanly on confirm, cancel, or escape.
