# Preset: Go
- **LANGUAGE:** `Go`
- **PACKAGE_MANAGER:** `go`
- **BUILD_CMD:** `go build ./...`
- **LINT_CMD:** `go vet ./...`
- **TEST_CMD:** `go test -race ./...`
- **IDIOMS:**
  - Accept interfaces, return concrete structs; define small consumer-side interfaces.
  - Explicit `(T, error)` returns wrapped with `fmt.Errorf("...: %w", err)` and `errors.Is`/`errors.As`.
  - Pass `context.Context` as first argument for cancellable I/O; keep `internal/` packages decoupled.
