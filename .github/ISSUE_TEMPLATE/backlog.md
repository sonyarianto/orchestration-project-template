---
name: Backlog / Feature
about: Feature or backlog item using EARS requirements + Gherkin scenarios
title: "[backlog] "
labels: backlog
assignees: []
---

## Context

What problem does this solve? Who benefits? Link to parent epic if any.

## Architecture / Boundary

- Domain / core logic affected:
- External I/O or transport boundary (CLI / HTTP / DB / UI):
- UI surface impact (`HAS_UI_SURFACE` in `PROJECT_PROFILE.md`): `none` / `yes`

## Scope

### In scope

- ...
- ...

### Out of scope

- ...

## EARS Requirements

### Ubiquitous

- THE system SHALL ...

### Event-driven

- WHEN <event>, THE system SHALL <response>.
- WHEN <event>, THE system SHALL <response> WITHIN <time>.

### State-driven

- WHILE <state>, THE system SHALL <response>.

### Unwanted behaviour

- IF <condition>, THEN THE system SHALL <response>.

### Optional

- WHERE <condition>, THE system SHALL <response>.

## Gherkin Scenarios

```gherkin
Feature: <feature name>
  Scenario: Happy path
    Given ...
    When ...
    Then ...

  Scenario: Error path
    Given ...
    When ...
    Then ...
```

## Acceptance Checklist

- [ ] `BUILD_CMD`, `LINT_CMD`, and `TEST_CMD` from `PROJECT_PROFILE.md` pass
- [ ] All EARS requirements and Gherkin scenarios are covered by automated tests
- [ ] If `HAS_UI_SURFACE=true`, void states (`empty`, `loading`, `partial`, `error`, `denied`) and target viewports are verified
- [ ] Dependencies resolved / documented below

## Depends on

- #<issue> or None
