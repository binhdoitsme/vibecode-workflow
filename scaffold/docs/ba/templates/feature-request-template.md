<!-- Copy to docs/ba/features/FEAT-###-<slug>/feature-brief.md and fill in.
     This folder is the feature's evidence trail: brief + stories + ACs + traceability + progress log. -->

# FEAT-###: <Feature name>

**Initiative:** INIT-### · **Status:** Draft | In review | Building | Done
**Requested by:** <name/role> · **Owner:** <name>
**Date opened:** YYYY-MM-DD · **Last modified:** YYYY-MM-DD

## 1. Feature brief (Phase 0–1)

**Problem / opportunity:** <what's broken or missing, for whom>
**Outcome:** <the change in behaviour or metric this feature must cause>
**Users affected:** <personas from the initiative doc>

## 2. Scope

**In scope:**
-

**Out of scope (explicit non-goals):**
-

**Assumptions / open questions:**
-

## 3. User stories (Phase 1)

Format: `US-###` · As a \<persona\> I want \<capability\> so that \<outcome\>.

| ID | Story | Persona | Priority |
| --- | --- | --- | --- |
| US-001 | As a … I want … so that … | | |

## 4. Business rules

| Rule | Statement | Source/rationale |
| --- | --- | --- |
| BR-001 | | |

## 5. Acceptance criteria (Phase 1 gate)

Full criteria live in `acceptance-criteria.md` (template alongside this one).
Every `AC-###` must be Given/When/Then and cover edge + error paths.

| AC ID | Story | Summary | Edge/error cases covered? |
| --- | --- | --- | --- |
| AC-001 | US-001 | | ☐ |

## 6. Prototype (Phase 2)

- Location: `prototypes/ui/<feature>/` · Screens labelled with `US`/`AC` IDs.
- [ ] Happy path walked for every `US-###`
- [ ] Empty + error states prototyped
- [ ] Reviewer sign-off (name/date): ______

## 7. Test cases — Playwright TDD (Phase 3)

- Spec file: `tests/e2e/<feature>.spec.ts` (template: `tests/e2e/example.spec.ts.template`)
- Rule: tests written from ACs **before** implementation; each test title carries its `AC-###`.
- [ ] All specs seen **red** against the prototype
- [ ] Coverage reviewer (Opus subagent) approved AC→test coverage

## 8. Full-stack build (Phase 4)

- Screens/API: <routes/endpoints this feature adds or changes>
- Data: <entities/fields>
- [ ] `npx playwright test` green
- [ ] Refactored while green (no behaviour change)

## 9. Traceability & progress (Phase 5)

- `traceability.md` complete — no orphan ACs (see template).
- `progress-log.md` updated this iteration.
- [ ] Definition of Done in `CLAUDE.md` §10 fully checked

## Feature checklist (copy to progress log each iteration)

- [ ] Progress report · [ ] BA docs · [ ] Prototype · [ ] Test cases · [ ] Executable code
