# FEAT-001 Traceability Matrix

`INIT-001 → FEAT-001 → US-001 → AC-00x → Playwright TC → code`

| Initiative | Feature | Story | Acceptance criterion | Gherkin scenario | Playwright test | Code | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| INIT-001 | FEAT-001 | US-001 | AC-001 run reconciliation | `@TC-001` | `AC-001: run…` | `app/reconcile` | ☐ |
| INIT-001 | FEAT-001 | US-001 | AC-002 no sales — empty | `@TC-002` | `AC-002: empty…` | `app/reconcile` | ☐ |
| INIT-001 | FEAT-001 | US-001 | AC-003 no permission | `@TC-003` | `AC-003: denied…` | `api/reconcile/run` | ☐ |
| INIT-001 | FEAT-001 | US-001 | AC-004 sync failed | `@TC-004` | `AC-004: sync…` | `api/reconcile/sync` | ☐ |

## Orphan checks

- [ ] No AC without a scenario + test
- [ ] No scenario/test without an AC
- [ ] No prototype screen without a `US`/`AC` label
- [ ] No code beyond ACs (scope creep → log in progress log)
