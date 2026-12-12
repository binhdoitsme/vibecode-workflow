<!-- Copy of docs/ba/templates/feature-progress-log-template.md, pre-filled for FEAT-001.
     Append one entry per iteration. One git commit per phase (CLAUDE.md §12). -->

# FEAT-001 Progress Log

## Iteration 1 — YYYY-MM-DD

**Loop phase reached:** 1 BA docs (worked example — fill hashes as you commit)

**Git commits this iteration (one per phase):**

| Phase | Commit | Hash | Subject |
| --- | --- | --- | --- |
| 0 Template | ☐ | `<short-hash>` | `feat(FEAT-001): phase 0 - template` |
| 1 BA docs | ☐ | `<short-hash>` | `feat(FEAT-001): phase 1 - BA docs (US/AC)` |
| 2 Prototype | ☐ | `<short-hash>` | `feat(FEAT-001): phase 2 - UI prototype` |
| 3 TDD red | ☐ | `<short-hash>` | `feat(FEAT-001): phase 3 - Playwright TDD (red)` |
| 4 Green (per slice) | ☐ | `<short-hash>` | `feat(FEAT-001): phase 4 - …` |
| 5 Verify | ☐ | `<short-hash>` | `feat(FEAT-001): phase 5 - verify + progress` |

**Revert point:** last known-good commit `<hash>` — `git revert <hash>` undoes one phase.

**Artifacts this iteration:**
- [ ] Progress (this entry + chat report)
- [ ] BA docs updated: feature-brief.md · acceptance-criteria.md
- [ ] Prototype updated: prototypes/ui/reconcile/index.html
- [ ] Human-readable test cases: test-cases.feature (@TC-001…004)
- [ ] Playwright tests: tests/e2e/reconcile.spec.ts (Phase 3)
- [ ] Executable code: app/… (Phase 4)
- [ ] Git commits: hashes above; `git status` clean per gate

**Decisions made:** Canonical worked example — replace FEAT-001 with your first real feature, keep the structure.
**Open questions / risks:** —
**Next iteration:** Walk prototype (Phase 2 gate), then generate Playwright specs red (Phase 3).

**Skills used:** using-superpowers → brainstorming → writing-plans → test-driven-development
**Subagents / model tiers:** Opus reviews · Sonnet builds · Haiku reports
**Evidence:** `npx playwright test` → (fill after Phase 3 red run)
