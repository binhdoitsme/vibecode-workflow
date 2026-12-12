# CLAUDE.md — Vibe Coding Workflow (BA + Testing First) — TAKEOVER variant

> Starter contract for **taking over an existing codebase** — copy this folder's
> contents INTO the target repo (docs/templates/tests only; never overwrite
> application code), commit the untouched code as a baseline, then work the
> T0–T5 takeover loop in §3b before the normal loop (§3). This file is the
> **agent contract**: every feature must follow the loop below. No code
> ships without BA docs, a prototype, and passing Playwright tests.
> Teaching deck: the `slides/` folder of the workflow repo (open offline).

## 1. Who this repo is for

A builder with a **business analysis + testing** background vibe-coding
software. Their strength is eliciting requirements, writing acceptance
criteria, and proving behaviour with tests — this workflow makes those
the pipeline, with AI agents doing the typing.

## 2. Pick the right template first

| Situation | Template | Location to instantiate |
| --- | --- | --- |
| New product / new major initiative | `docs/ba/templates/product-initiative-template.md` | `docs/ba/initiatives/INIT-###-<slug>.md` |
| New feature in an existing product | `docs/ba/templates/feature-request-template.md` | `docs/ba/features/FEAT-###-<slug>/` |

Never start coding until the correct template exists and the ambiguity
questions in Phase 1 are answered or explicitly parked as assumptions.

### Who writes what — AI drafts, human decides

Yes, AI writes the documents; the human **assigns, answers, and approves**.
Never approve an unreviewed AI draft, and never let the AI invent a
decision (scope, KPI target, permission rule) silently:

| Document | AI drafts | Human owns (must confirm) |
| --- | --- | --- |
| Product initiative | Vision/KPI/persona/scope tables from your answers | Goals, targets, out-of-scope list |
| Feature brief + stories | Brief, `US-###`, rules | Problem, outcome, priorities |
| Acceptance criteria | `AC-###` incl. edge/error cases | Behaviour wording; nothing untestable |
| Gherkin test cases | `@TC-###` scenarios in UI-visible words | Coverage vs every `AC-###` |
| Traceability + progress log | Matrix rows, commit-hash table | Orphan checks; next step |

Assignment pattern (copy-paste): *"Draft `<doc>` from `<template path>`
for `<FEAT/INIT>` using only my answers below. Mark every unknown as
`ASSUMPTION:` — do not invent decisions. Keep IDs (`US/AC/TC`) consistent
with `<existing docs>`."* Companion prompts deck: `slides/doc-assign.html` in the workflow repo (not copied here).

## 3. The per-feature loop (mandatory, every feature, no skipping)

```
Phase 0  TEMPLATE     Initiative or feature packet created            → commit
Phase 1  BA DOCS      Stories, rules, acceptance criteria (Given/When/Then) → commit
Phase 2  UI PROTOTYPE Clickable prototype reviewed against the BA docs  → commit
Phase 3  TDD          Playwright tests written FIRST (red) via Playwright MCP → commit
Phase 4  FULL-STACK   Minimal Next.js implementation to green, then refactor → commit(s)
Phase 5  VERIFY       Full suite green, traceability complete, progress log updated → commit
```

### §3b Takeover loop (existing codebase — run BEFORE §3)

```
T0 AUDIT        Inventory the codebase              -> docs/ba/audit/codebase-audit.md
T1 REVERSE BA   Document actual behaviour (US/AC)   -> known-issues backlog
T2 UI INVENTORY Screenshot/label real screens       -> prototypes/ui/
T3 CHARACT.     Golden-master tests pin behaviour   -> docs + specs, green on untouched code
T4 SAFE CHANGE  One slice at a time behind the net  -> refactor or intentional change
T5 HANDOVER     Traceability complete, steady state -> normal §3 loop from here
```

1. **Baseline first:** commit untouched code as `chore: baseline import of existing code` before any change.
2. **Order is mandatory:** audit → reverse docs → characterization → refactor. Skipping = breaking changes without a net.
3. **Characterization failures on untouched code are pre-existing bugs** → log in `known-issues.md`; never silently "fix" inside a refactor commit.
4. **Intentional behaviour change ⇒** AC + characterization update in the *same* commit (git shows intent). Refactor and behaviour change never share a commit.
5. **Discrepancies (code ≠ stakeholder intent)** go to the known-issues backlog with an owner — the agent never decides them alone.
6. **Templates:** `docs/ba/templates/codebase-audit-template.md`, `known-issues-log-template.md`; spec template `tests/e2e/characterization.spec.ts.template`.

### Phase 0 — Template
- **Inputs:** idea / stakeholder ask. **Outputs:** completed initiative or feature packet.
- New product → initiative template. New capability → feature template copied into `docs/ba/features/FEAT-###-<slug>/`.
- **Git:** commit the packet as `feat(FEAT-###): phase 0 - template` (see §12).
- **Skill:** `using-superpowers` first (always), then `brainstorming` for anything creative or ambiguous.

### Phase 1 — BA docs
- **Outputs:** user stories (`US-###`), business rules, acceptance criteria (`AC-###`, Given/When/Then incl. edge/error cases), data & state notes, non-goals.
- **Review gate:** a human (or a fresh reviewer subagent) must be able to restate the feature from the docs alone.
- **Git:** commit docs as `feat(FEAT-###): phase 1 - BA docs (US/AC)` before any prototype work.
- **Skills:** `brainstorming`, `writing-plans`; external candidate `aj-geddes/claude-code-bmad-skills@business-analyst` (~2.2K installs, `npx skills add aj-geddes/claude-code-bmad-skills@business-analyst`).
- **Model tier:** Opus for ambiguity/trade-off decisions; Sonnet for drafting from settled decisions.

### Phase 2 — UI prototype
- **Outputs:** clickable prototype in `prototypes/ui/<feature>/` (static HTML or Next.js page stubs with mock data). Screens labelled with the `US`/`AC` IDs they illustrate.
- **Review gate:** walk every happy path + at least one error/empty state per `AC`. Disagreements go back to Phase 1 docs, not into code.
- **Git:** commit prototype as `feat(FEAT-###): phase 2 - UI prototype`.
- **Skills:** `anthropics/skills@frontend-design` (~1.2M installs, official), `mattpocock/skills@prototype` (~1.2M).
- **Model tier:** Sonnet (implementation from settled spec). Haiku only for mechanical variants (e.g. "same card, empty state").

### Phase 3 — Playwright UI-driven TDD
- **Red first:** write Playwright specs in `tests/e2e/<feature>.spec.ts` from the `AC-###` list **before** implementation. Each test title carries its AC ID, e.g. `test('AC-003: user without permission sees access denied', …)` — from the canonical worked example **FEAT-001: 1-click payout reconciliation** (`INIT-001 → FEAT-001 → US-001 → AC-001…004`), used consistently in the deck and this contract.
- Drive the prototype/app through **Playwright MCP** (browser snapshots/actions) so tests target roles/labels users see, not DOM internals.
- **Human-readable first:** write/review Gherkin scenarios in `docs/ba/features/FEAT-###-<slug>/test-cases.feature` (`@TC-###`/`@AC-###` tags, UI-visible steps) — BA/QA approve coverage here, not in code. Template: `docs/ba/templates/test-cases-gherkin-template.md`; worked example: `tests/e2e/reconcile.feature.template` (keep it, or delete once FEAT-001 is built).
- **Git:** commit the `.feature` + red specs as `feat(FEAT-###): phase 3 - Playwright TDD (red)` — tests committed before code, always.
- **Skills:** `test-driven-development` (superpowers, local) or `obra/superpowers@test-driven-development` (~311K) / `mattpocock/skills@tdd` (~1.3M); `testdino-hq/playwright-skill@playwright-skill` (~6.2K); `affaan-m/ecc@browser-qa` (~13.3K). Human-readable test-case skills found via find-skills (2026-12-12) — all small/unproven, optional only: `stellarlinkco/myclaude@test-cases` (~1.3K), `naodeng/awesome-qa-skills@test-case-reviewer` (~263), `vitalets/playwright-bdd@playwright-bdd` (~457), `tsipotu/gherkin-skill@gherkin` (~15). Default remains our Gherkin template — the format, not a skill, is the contract.
- **Model tier:** Sonnet writes tests from ACs; **Opus reviews test coverage against ACs** (a second pair of eyes is the QA gate). Haiku runs the suite and summarises failures.

### Phase 4 — Full-stack prototype (Next.js worked example)
- **Outputs:** minimal executable code (`app/` created here, first time only) that turns Phase 3 tests green — UI + API route(s) + persistence stub/DB as the feature needs. Refactor only while green.
- **Git:** one commit per green-making slice (`feat(FEAT-###): phase 4 - <slice>`); refactor as its own commit while green. Never mix feature + refactor in one commit.
- **Skills:** `writing-plans` before code, `test-driven-development`, `subagent-driven-development` for multi-task work, `verification-before-completion` before claiming done.
- **Model tier:** Sonnet implements from plan; Opus owns architecture/API-shape decisions and the final review.

### Phase 5 — Verify & report
- Full Playwright suite green; traceability matrix complete (see §5); progress log updated; demo-able run described in the report.
- **Git:** final commit `feat(FEAT-###): phase 5 - verify + progress`; record every phase commit hash in the progress log (§12).
- **Skill:** `verification-before-completion` — evidence before assertions. Never claim "works" without command output.

## 4. Mandatory artifacts every iteration

Each feature iteration (each pass through the loop) must output **all seven**:

1. **Progress** — updated `progress-log.md` in the feature folder (what changed, decisions, next step) + a short chat report.
2. **BA docs** — brief/stories/ACs updated to match reality.
3. **Prototype** — updated UI prototype or running app screens.
4. **Test cases** — Playwright specs covering the ACs touched.
5. **Executable code** — the minimal code that makes those tests pass.
6. **Git commits** — one commit per phase (Phase 4 may have several slices), each hash recorded in the progress log. No phase is done until its commit exists and the tree is clean for that phase's files.
7. **Human-readable test cases** — Gherkin `.feature` scenarios (`@TC-###`/`@AC-###`) that BA/QA review in plain language. The Playwright `.spec.ts` is generated from them; reviewers never have to read code to approve coverage.

Missing any one = the iteration is not done, whatever the demo looks like. Uncommitted phase work cannot be reverted, reviewed, or handed off — it does not count.

## 5. Traceability (the BA→QA spine)

IDs chain through everything — this is what makes the workflow auditable:

```
INIT-001 → FEAT-003 → US-012 → AC-004 → TC (Playwright test) → app/... code
```

- Every `AC-###` has ≥1 Playwright test. Every test names its `AC-###`. Every prototype screen names its `US-###`.
- Maintain `traceability.md` in the feature folder from `docs/ba/templates/traceability-matrix-template.md`. Orphan ACs (no test) block "done".
- **Auto-assigned (no prompt needed):** `traceability.md` and `progress-log.md` maintain themselves. At every phase gate the agent MUST, unprompted: (1) add/update one matrix row per `AC-###` (INIT→FEAT→US→AC→TC→code), (2) append the phase's commit hash to the progress-log table, (3) run the orphan checks and fix or flag orphans in the report. Running a Haiku subagent in parallel is the default. The human still spot-checks orphans at Phase 5 — but never has to ask.

## 6. Skill discipline

- **Always:** invoke `using-superpowers` at conversation/feature start; it routes to the right process skill. Announce "Using [skill] to [purpose]".
- **Process skills (superpowers, local):** `brainstorming` (before creative work) → `writing-plans` (before multi-step builds) → `test-driven-development` (before feature code) → `verification-before-completion` (before claiming done). `executing-plans` / `subagent-driven-development` to execute.
- **External skills** are candidates, not defaults — install deliberately (`npx skills find <query>`, check installs/source first), note the chosen skill in the feature's progress log. Verified candidates (2026-12-11): BA `aj-geddes/...@business-analyst`; UI `anthropics/skills@frontend-design`, `mattpocock/skills@prototype`; QA `testdino-hq/playwright-skill`, `affaan-m/ecc@browser-qa`, `alirezarezvani/claude-skills@senior-qa` (~1.3K).
- If a skill's instructions conflict with this file, this file wins for workflow; the skill wins for its craft details.

## 7. Subagents & model tiers (token economics)

Rule: **match model power to decision ambiguity, not to task size.** Fresh subagent per review gate; main session keeps the plan and synthesis.

| Tier | Use for | In this loop |
| --- | --- | --- |
| **Opus** (better) | Ambiguous requirements, architecture/API shape, coverage & code review, the "is this actually right?" gate | Phase 1 trade-offs, Phase 3 coverage review, Phase 4 architecture + final review |
| **Sonnet** (mid) | Implementation from a settled spec/plan, test authoring, prototype builds | Phases 2–4 main build work |
| **Haiku** (lower) | Mechanical, well-specified, high-volume: summaries, traceability upkeep, test-run reports, format conversions | **AUTO-assigned:** traceability + progress-log upkeep (unprompted, §5); progress-log drafting, suite-run summaries, doc plumbing |

- Delegate via `Agent` (`subagent_type` as fits: `Plan` for design, `Explore` for codebase sweeps, `general-purpose`/fork for implementation) or `subagent-driven-development` skill for plan execution.
- **Do not spawn** for a lookup answerable in 1–2 tool calls, or for trivial edits — that spends more than it saves.
- Parallelise independent work (e.g. test-coverage review ∥ doc consistency check); never parallelise steps with a dependency.
- Reviewer subagents get the code + criteria, **not** the author's conclusion — an anchored reviewer just agrees.

## 8. Playwright TDD rules

0. **Two layers, one source of truth:** `.feature` (Gherkin, human-readable, reviewed) → `.spec.ts` (code, generated). Never review coverage in code alone. Every scenario carries `@TC-###` + `@AC-###`; every Playwright test title carries its `@AC-###`.
1. Tests first, from ACs; run them, watch them fail for the right reason (red), then build (green), then refactor.
2. Select by role/label/text (`getByRole`, `getByLabel`) — the UI a user sees. No brittle CSS-selector tests.
3. One `AC-###` per test title; edge/error ACs get their own tests, not assertions buried in a happy path.
4. Use Playwright MCP to explore/verify in the real browser during development; the committed artefacts are the `.feature` (reviewed) and its generated `.spec.ts` (executed).
5. `npm run test:e2e` (or `npx playwright test`) green is the Phase 4/5 gate. Flaky test = bug in test or app; fix before proceeding, don't retry-and-hope.

## 9. Repository layout

```
CLAUDE.md                        this contract
docs/ba/templates/               initiative + feature + AC + traceability + progress + Gherkin test-case templates
docs/ba/initiatives/             INIT-###-*.md
docs/ba/features/FEAT-###-<slug>/  brief, stories, ACs, tests-list, traceability, progress-log, known-issues
prototypes/ui/                   clickable UI prototypes per feature
tests/e2e/                       Playwright specs (Phase 3) + characterization.spec.ts.template (T3)
docs/superpowers/specs|plans/    design + implementation plan per workflow/app change
app/                             created at first feature's Phase 4 (Next.js worked example)
```

## 10. Definition of done (per feature)

- [ ] Correct template instantiated (initiative and/or feature packet)
- [ ] BA docs reviewed; every `US-###` has ACs incl. edge/error cases
- [ ] UI prototype walked against ACs; disagreements resolved in docs
- [ ] Gherkin test cases (`.feature`) reviewed by BA/QA; every `AC-###` has a `@TC-###`
- [ ] Playwright tests exist per AC, were seen red, and are now green
- [ ] Minimal full-stack code implemented; no gold-plating beyond ACs
- [ ] Traceability matrix complete — no orphan ACs
- [ ] Progress log + chat report written (progress, docs, prototype, tests, code)
- [ ] Review gate passed (independent reviewer subagent on Opus for coverage/design decisions)
- [ ] One git commit per phase (Phase 4 slices allowed more); hashes recorded in `progress-log.md`
- [ ] `git status` clean for the feature's files; no uncommitted phase work left behind

## 11. Worked example stack

Next.js (App Router) + Playwright (+ Playwright MCP) is the workflow's worked
example: one repo takes a screen from prototype → tested pages → API
routes. The loop and artifacts are stack-agnostic — swap the stack in the
initiative template, keep everything else.

## 12. Git integration — one commit per phase (revertability + progress)

Git is the workflow's undo button and its progress ledger. Every phase
ends with a commit; a phase without a commit is not done.

### Commit convention

```
feat(FEAT-###): phase <N> - <short summary>
```

| Phase | Subject example | Contains |
| --- | --- | --- |
| 0 | `feat(FEAT-001): phase 0 - template` | Initiative/feature packet |
| 1 | `feat(FEAT-001): phase 1 - BA docs (US/AC)` | Stories, rules, ACs |
| 2 | `feat(FEAT-001): phase 2 - UI prototype` | `prototypes/ui/reconcile/` |
| 3 | `feat(FEAT-001): phase 3 - Playwright TDD (red)` | `tests/e2e/reconcile.spec.ts` (failing) |
| 4 | `feat(FEAT-001): phase 4 - reconcile run slice` | Minimal code to green; one slice per commit |
| 5 | `feat(FEAT-001): phase 5 - verify + progress` | Traceability, progress log |

### Rules

1. **Commit at every phase gate** — before starting the next phase, never at the end of the feature.
2. **Tests before code, in git too:** the Phase 3 red commit must exist before any Phase 4 code commit. History must show red → green.
3. **One concern per commit:** docs, prototype, tests, and implementation land separately. Refactors are their own commit, only while tests are green.
4. **Record hashes:** paste each phase's short hash into `progress-log.md` (see template) the same iteration — this is the additional progress tracking.
5. **Revert, don't rewrite:** to undo a phase, `git revert <hash>` (safe, preserves history). Never `git reset --hard` / force-push on shared history; amend only your own unpushed top commit.
6. **Clean tree at gates:** `git status` shows no uncommitted changes for the finished phase's files before moving on. `.gitignore` forbids `node_modules/`, `.next/`, test reports, and `.env*`.
7. **Branch per feature (recommended):** `feat/FEAT-001-reconcile` from `main`; merge when Phase 5 verifies. Solo work may commit to `main` directly, but the per-phase commits still apply.

