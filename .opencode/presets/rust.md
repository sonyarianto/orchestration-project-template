# Preset: Rust
- **LANGUAGE:** `Rust`
- **PACKAGE_MANAGER:** `cargo`
- **BUILD_CMD:** `cargo check --all-targets`
- **LINT_CMD:** `cargo clippy --all-targets -- -D warnings`
- **TEST_CMD:** `cargo test`
- **IDIOMS:**
  - Parse, don't validate: newtypes and enums to make invalid states unrepresentable.
  - Typed errors (`thiserror` for libraries, `anyhow` only at binary/CLI edges); no `.unwrap()` in production paths.
  - Ownership & traits for decoupling I/O from pure domain modules.
