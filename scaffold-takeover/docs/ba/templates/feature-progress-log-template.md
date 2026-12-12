<!-- Copy to docs/ba/features/FEAT-###-<slug>/progress-log.md.
     Append one entry per iteration. An iteration that skips an artifact is not done.
     One git commit per phase (CLAUDE.md §12) — record every hash below. -->

# FEAT-### Progress Log

## Iteration N — YYYY-MM-DD

**Loop phase reached:** 0 Template · 1 BA docs · 2 Prototype · 3 TDD red · 4 Green · 5 Verified

**Git commits this iteration (one per phase):**

| Phase | Commit | Hash | Subject |
| --- | --- | --- | --- |
| 0 Template | ☐ | `<short-hash>` | `feat(FEAT-###): phase 0 - …` |
| 1 BA docs | ☐ | `<short-hash>` | `feat(FEAT-###): phase 1 - …` |
| 2 Prototype | ☐ | `<short-hash>` | `feat(FEAT-###): phase 2 - …` |
| 3 TDD red | ☐ | `<short-hash>` | `feat(FEAT-###): phase 3 - …` |
| 4 Green (per slice) | ☐ | `<short-hash>` | `feat(FEAT-###): phase 4 - …` |
| 5 Verify | ☐ | `<short-hash>` | `feat(FEAT-###): phase 5 - …` |

**Revert point:** last known-good commit `<hash>` — `git revert <hash>` undoes one phase without rewriting history.

**Artifacts this iteration:**
- [ ] Progress (this entry + chat report)
- [ ] BA docs updated: <files/IDs changed>
- [ ] Prototype updated: <path/screens>
- [ ] Test cases: <spec file, ACs covered, red→green evidence>
- [ ] Executable code: <files, behaviour>
- [ ] Git commits: one per phase reached; hashes recorded above; `git status` clean

**Decisions made:** <what was decided, by whom, why — esp. assumptions parked in Phase 1>
**Open questions / risks:** …
**Next iteration:** <single next step>

**Skills used:** <e.g. brainstorming, writing-plans, test-driven-development, playwright-skill — note any external skill installed>
**Subagents / model tiers:** <e.g. Opus coverage review, Sonnet build, Haiku report>
**Evidence:** <command output snippet, e.g. `npx playwright test` → 6 passed>
