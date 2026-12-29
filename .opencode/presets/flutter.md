# Preset: Flutter (Dart)
- **LANGUAGE:** `Dart (Flutter)`
- **PACKAGE_MANAGER:** `flutter pub`
- **BUILD_CMD:** `dart analyze --fatal-infos`
- **LINT_CMD:** `dart format --output=none --set-exit-if-changed .`
- **TEST_CMD:** `flutter test`
- **IDIOMS:**
  - Enable `HAS_UI_SURFACE: true` in `PROJECT_PROFILE.md` so Wave 3 applies Surface Thinking (`C, V, N` for widget states).
  - Keep widgets pure/presentational; isolate business logic and state management (Riverpod/Bloc/Notifier) from UI and platform plugins.
  - Use sealed classes / `Result` types for explicit error and void states (`AsyncValue` / loading / empty / error / denied).
