# Preset: Next.js (TypeScript / App Router)
- **LANGUAGE:** `TypeScript (Next.js App Router)`
- **PACKAGE_MANAGER:** `pnpm`
- **BUILD_CMD:** `npx tsc --noEmit && npm run build`
- **LINT_CMD:** `npm run lint`
- **TEST_CMD:** `npx vitest run`
- **IDIOMS:**
  - Enable `HAS_UI_SURFACE: true` in `PROJECT_PROFILE.md` so Wave 3 applies Surface Thinking (`C, V, N` for loading/error/empty/denied states).
  - Keep pure domain logic and schema validation (`zod`/standard schema) outside React components and Route Handlers.
  - Enforce Server vs Client Component boundaries: push `"use client"` to leaf interactive components only; validate all Server Action / API inputs at the boundary.
