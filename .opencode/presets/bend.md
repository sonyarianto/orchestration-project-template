# Preset: Bend (Formal Verification / Parallel Functional)
- **LANGUAGE:** `Bend (Bend 2)`
- **PACKAGE_MANAGER:** `bend`
- **BUILD_CMD:** `bend gen-c main.bend` <!-- or `none` when verifying proofs only -->
- **LINT_CMD:** `none`
- **TEST_CMD:** `bend --verdict main.bend`
- **IDIOMS:**
  - Separate specifications (`LAWS.bend` with `law` invariants) from proofs (`PROOF.bend` via induction/rewriting) and entrypoints (`main.bend`).
  - **Non-tautology rule:** Avoid trivial reflexive checks on constant functions; prove properties over `>= 2` distinct inputs or inductive arguments.
  - `bend --verdict` invokes Bend's Lean 4 verification kernel via BendTT; treat `COUNTEREXAMPLE` as a non-suppressible design flaw requiring back-arc to Wave 3.
