# FEAT-001: 1-click payout reconciliation

**Initiative:** INIT-001 · **Status:** Draft (worked example — replace with your first feature)
**Personas:** Ops lead (US-001) · Merchant (observer)

## 1. Feature brief (Phase 0–1)

**Problem:** Ops reconciles daily payouts by spreadsheet; mismatches surface days late.
**Outcome:** One click runs reconciliation; every diff shows a reason, or an empty state proves "nothing to reconcile".
**Users affected:** Ops lead.

## 2. Scope

**In scope:** Run button, diffs list with reasons, empty state, permission gate, sync-failure banner + Retry.
**Out of scope:** Auto-fix of diffs, scheduled runs, merchant self-service.
**Assumptions:** Sales sync exists upstream; `reconcile:run` permission modeled simply.

## 3. User stories (Phase 1)

| ID | Story | Persona | Priority |
| --- | --- | --- | --- |
| US-001 | As an Ops lead I want to run reconciliation so that payouts match sales | Ops lead | Must |

## 4. Business rules

| Rule | Statement |
| --- | --- |
| BR-001 | A run never shows partial diffs when sync failed |
| BR-002 | Only `reconcile:run` holders see the Run button |

## 5. Acceptance criteria (Phase 1 gate)

| AC ID | Story | Summary | Edge/error |
| --- | --- | --- | --- |
| AC-001 | US-001 | Run shows diffs with reasons | ☐ |
| AC-002 | US-001 | No sales → empty state | ☐ |
| AC-003 | US-001 | No permission → access denied, no Run | ☐ |
| AC-004 | US-001 | Sync failed → banner + Retry, no partials | ☐ |

_Full Given/When/Then: `acceptance-criteria.md` in this folder._

## 6. Prototype (Phase 2)

- Location: `prototypes/ui/reconcile/` · Screens: Run (AC-001) · Diffs (AC-001) · Empty (AC-002) · Denied (AC-003) · Banner (AC-004)

## 7. Test cases — Gherkin + Playwright TDD (Phase 3)

- Human layer: `test-cases.feature` (`@TC-###`/`@AC-###`) — BA/QA review here.
- Executable layer: `tests/e2e/reconcile.spec.ts`, generated from the `.feature`. Red before Phase 4.

## 8. Full-stack build (Phase 4)

- `app/reconcile/` + `app/api/reconcile/run|sync/` — minimal code to green AC-001…004.

## 9. Traceability & progress (Phase 5)

- `traceability.md` + `progress-log.md` in this folder; one git commit per phase (`CLAUDE.md §12`).
