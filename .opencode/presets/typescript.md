# Preset: TypeScript (Node.js)
- **LANGUAGE:** `TypeScript (ESM)`
- **PACKAGE_MANAGER:** `npm`
- **BUILD_CMD:** `npx tsc --noEmit`
- **LINT_CMD:** `none`
- **TEST_CMD:** `node --test test/*.test.ts`
- **IDIOMS:**
  - Discriminated unions for `Result<A, E>` and domain errors.
  - `readonly` properties on domain types; pure functions in `src/domain/`.
  - Dependency injection via function parameters or small interfaces; I/O isolated at `src/cli.ts` / `src/adapters/`.
