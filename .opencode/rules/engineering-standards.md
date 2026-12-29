# Engineering Standards

## 1. Architecture & Decoupling
- **Pure core, thin shell:** Keep domain logic independent of transport/framework (CLI, HTTP, UI) and persistence drivers.
- **Single responsibility:** Small, focused modules/functions with shallow nesting and early returns.
- **Idiomatic first:** Follow the target language's standard idioms, naming, error handling, and directory layout (see `PROJECT_PROFILE.md` / preset).
- **No circular dependencies** and no hidden global mutable state.

## 2. Code Hygiene
- **No stubs or fake data:** Every handler must be real; no `TODO`, `FIXME`, `HACK`, or `not-implemented` placeholders.
- **No lint/type suppressions:** Never use `@ts-ignore`, `eslint-disable`, `#[allow(...)]`, `//nolint`, or `# type: ignore`.
- **No dead weight:** Remove unused imports, fields, and commented-out code.
- **Names carry meaning:** Prefer expressive types and names over narrative comments; comment only non-obvious *why* (or language-required safety notes like `// SAFETY:`).

## 3. Contract-First Testing
- Derive tests from domain invariants, not implementation details.
- Invert the contract: test missing preconditions, invalid boundaries, and state transitions across non-initial states.
- Avoid trivial tests that only assert a constructor or mock returns what it was given.
