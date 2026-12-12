# Takeover Scenario — Slides + Scaffold Plan

> **For agentic workers:** REQUIRED SUB-SKILL: plan approved by human → build per §4–5 below, then verify (§6).

**Goal:** Add the "take over an existing codebase" scenario to the workflow: new slides in the main deck + a `scaffold-takeover/` starter mirroring `scaffold/` for greenfield.

**Core delta vs greenfield:** start from code, not requirements — audit first, reverse-engineer BA docs from observed behaviour, pin current behaviour with characterization tests *before* changing anything, then refactor/extend slice-by-slice behind that net. Steady state folds back into the normal loop.

## 1. Slides (append to slides/index.html, #18–24; counter auto-updates)

| # | Title | Content | Chips |
|---|---|---|---|
| 18 | Take over existing code | Scenario intro: greenfield vs takeover delta table (start point, docs source, test intent); rule: characterization before refactor | using-superpowers |
| 19 | T0 · Codebase audit | Inventory: stack, entry points, build/run/test commands, git history, dead-code & risk hotspots → `codebase-audit.md`; commit `phase 0 - audit` | brainstorming; Opus |
| 20 | T1 · Reverse BA docs | Observe & document what code *does*: US/AC describe actual behaviour; stakeholder confirms intended vs actual → discrepancy backlog | writing-plans; Opus |
| 21 | T2 · UI inventory | Map routes/screens of the real app, label reverse US/AC; "prototype" = screenshots/recordings, no redesign yet | frontend-design; Sonnet |
| 22 | T3 · Characterization tests | Playwright golden-master tests pinning current behaviour FIRST (they pass on untouched code = baseline); failures found = existing bugs → known-issues log | test-driven-development; Opus coverage review |
| 23 | T4 · Safe-change loop | Refactor/extend one slice at a time behind the net; intentional behaviour change updates AC + characterization in same commit; new features use normal loop | writing-plans; Sonnet |
| 24 | T5 · Handover & steady state | Reverse-built traceability, known-issues/runbook, onboarding notes; then normal loop forever | verification-before-completion; Haiku upkeep |

Running example stays FEAT-001 reconcile (existing screens/codebase being taken over). VI translations per established rules (orphan/anti-pattern/pipeline/slice/copy-paste stay English).

## 2. Scaffold (scaffold-takeover/)

```
scaffold-takeover/
  CLAUDE.md                  takeover variant of the contract (see §3)
  README.md                  copy INTO existing repo — never overwrite code
  .gitignore                 same as scaffold/
  docs/ba/templates/         codebase-audit, characterization-test-cases,
                             known-issues-log + greenfield templates reused
  docs/ba/audit/             INIT-###-audit.md (filled example: reconcile app)
  docs/ba/features/FEAT-001-reconcile/   reverse-built packet (brief/AC/.feature/traceability/progress)
  prototypes/ui/reconcile/   index.html stub = screen inventory (screenshots stand-in)
  tests/e2e/                 characterization.spec.ts.template + reconcile.feature.template
```

## 3. Contract deltas (takeover CLAUDE.md = live contract + these rules)

1. **Baseline first:** commit untouched code as `chore: baseline import of existing code` before any change.
2. **Audit before docs; docs before tests; characterization before refactor** — order is mandatory, skipping = breaking changes without a net.
3. Characterization failures on untouched code are logged as known issues, never "fixed" silently inside a refactor commit.
4. Intentional behaviour change ⇒ AC + characterization update in the *same* commit (git shows intent).
5. Discrepancies (code ≠ stakeholder intent) go to the known-issues backlog with owner, never decided by the agent.

## 4. Repo wiring

- Live `CLAUDE.md` §9 layout + README map: add `scaffold-takeover/` row.
- Main deck appendix: takeover slides row; `doc-assign.html` unchanged.

## 5. Build order

1. Slides 18–24 (+ VI dict)
2. `scaffold-takeover/` (CLAUDE.md, templates, FEAT-001 packet, prototype stub, README)
3. Wiring (CLAUDE.md §9, README, appendix)
4. Verify (§6) → commit `feat(docs): phase 5 - takeover scenario slides + scaffold`

## 6. Verification

- `node --check` both decks; tag balance; gross-term grep = 0
- Copy-test: `cp -R scaffold-takeover/. /tmp/takeover-test/` into a dummy existing repo, ensure no code files are overwritten by design, `git init` + baseline commit works
- VI↔EN round-trip on new slides
