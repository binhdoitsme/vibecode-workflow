<!-- Copy to docs/ba/features/FEAT-###-<slug>/traceability.md.
     The BA→QA spine. An AC with no test (or a test with no AC) blocks Done. -->

# FEAT-### Traceability Matrix

`INIT → FEAT → US → AC → Playwright TC → code`

| Initiative | Feature | Story | Acceptance criterion | Playwright test (`tests/e2e/…spec.ts`) | Code (`app/…`) | Status |
| --- | --- | --- | --- | --- | --- | --- |
| INIT-001 | FEAT-001 | US-001 | AC-001 | `test('AC-001: …')` | `app/…` | ☐ red · ☐ green · ☑ verified |

## Orphan checks

- [ ] No AC without a test
- [ ] No test without an AC
- [ ] No prototype screen without a `US`/`AC` label
- [ ] No code path without an AC (features beyond spec = scope creep: log it in the progress log)
