# Preset: C# (.NET)
- **LANGUAGE:** `C# (.NET 8+)`
- **PACKAGE_MANAGER:** `dotnet`
- **BUILD_CMD:** `dotnet build --no-restore`
- **LINT_CMD:** `dotnet format --verify-no-changes`
- **TEST_CMD:** `dotnet test --no-build`
- **IDIOMS:**
  - Enable nullable reference types (`<Nullable>enable</Nullable>`); use `record` / `readonly record struct` for immutable domain types.
  - Keep `Domain` and `Application` layers free of ASP.NET/EF Core transport concerns; invert external I/O behind small interfaces.
  - Pass `CancellationToken` through all async I/O boundaries; avoid `.Result` / `.Wait()` blocking calls.
