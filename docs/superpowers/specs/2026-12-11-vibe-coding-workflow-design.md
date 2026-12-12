# Vibe Coding Workflow for BA + Testing Backgrounds — Design

**Date:** 2026-12-11
**Status:** Approved direction (Approach A, Next.js + Playwright example, full scaffold, two templates)

## Intent and why

Initiate this repository as an HTML slideshow that teaches and governs a
vibe-coding workflow designed for someone whose professional strength is
business analysis and testing, not software engineering. The deck is not
theory: `CLAUDE.md` in the repo root is the enforceable contract future
agents follow, and the scaffold makes feature #1 runnable on day one.

The reader's advantage is reframed explicitly: BA elicitation and QA
traceability are exactly the disciplines AI-assisted building usually
skips. The workflow turns those strengths into the pipeline itself.

## Goals

1. One repeatable per-feature loop: Requirements → BA docs → UI prototype
   → Playwright UI-driven TDD → full-stack prototype (Next.js example).
2. Every iteration produces all of: progress report, BA docs, prototype,
   test cases, executable code. No iteration ships code alone.
3. Two entry templates, chosen up front:
   - **Base product initiative** — once per product; vision, KPIs,
     personas, scope, constraints, roadmap. Everything traces back to it.
   - **Feature request** — per feature; brief → stories → acceptance
     criteria → prototype → tests → build → traceability.
4. Skill usage named on the phase slides (superpowers-led development,
   plus `find-skills` candidates for BA/QA/UI verified 2026-12-11).
5. Subagent/model-tier strategy per phase (Opus / Sonnet / Haiku) to
   save tokens without losing review quality.
6. Playwright MCP UI-driven TDD: tests written from acceptance criteria
   before implementation, driven through the real browser UI.

## Non-goals / anti-goals

- Not a production engineering handbook (no CI/CD, observability,
  security hardening beyond noting them as initiative-level decisions).
- Not stack-locked: Next.js + Playwright is the worked example only.
- Anti-goal: "prompt → code" without BA docs or tests — treated as
  workflow failure even if the demo appears to work.

## Constraints

- Deck is a single self-contained local HTML file (`slides/index.html`),
  no build step, no CDN dependency, opens offline, versioned in git.
- Repo starts empty; scaffold must not pretend a Next.js app already
  exists — `app/` is created by the first feature's build phase.
- Skill recommendations must be verified (install count, source) before
  being presented as defaults; low-count skills flagged as optional.

## Approaches considered

| Approach | Trade-off | Verdict |
|---|---|---|
| **A. Single-file HTML deck + CLAUDE.md + templates/scaffold** | Editing = one HTML file; zero tooling; works offline; upgrade path stays open | **Chosen** |
| B. Reveal.js deck | Mature navigation, but CDN/vendor dependency and muddier theming | Rejected |
| C. Vite/React slide app | Flexible, but build tooling contradicts the lean prototype story | Rejected |

## Structure decided

```
CLAUDE.md                              agent contract for every feature
README.md                              repo map + how to present/run
slides/index.html                      the deck (~16 slides)
docs/ba/templates/
  product-initiative-template.md       once per product
  feature-request-template.md          per feature (master packet)
  acceptance-criteria-template.md      Given/When/Then + edge cases
  traceability-matrix-template.md      INIT→FEAT→US→AC→TC→code
  feature-progress-log-template.md     per-iteration progress
docs/ba/initiatives/  features/        instantiated copies live here
prototypes/ui/                         clickable UI prototypes
tests/e2e/                             Playwright specs (written first)
docs/superpowers/specs|plans/          design + plan per workflow change
```

Per-feature folder: `docs/ba/features/FEAT-001-<slug>/` holding brief,
stories, acceptance criteria, test cases, traceability, progress log —
so one feature's full evidence trail sits in one place.

## Skill mapping (verified via find-skills, 2026-12-11)

- Process/dev: `using-superpowers` first, then `brainstorming`,
  `writing-plans`, `test-driven-development`, `verification-before-completion`,
  `subagent-driven-development` (all locally installed superpowers skills).
- BA: `aj-geddes/claude-code-bmad-skills@business-analyst` (2.2K installs);
  official `anthropics/skills@frontend-design` (1.2M) for UI prototypes.
- QA/Playwright: `testdino-hq/playwright-skill` (6.2K),
  `affaan-m/ecc@browser-qa` (13.3K); TDD via `obra/superpowers`
  `test-driven-development` (311K) / `mattpocock/skills@tdd` (1.3M).

## Model-tier strategy (summary; full table in CLAUDE.md and deck)

Opus for ambiguity, architecture, and independent review; Sonnet for
implementation from a settled spec; Haiku for mechanical/reporting work
(summaries, traceability upkeep, test-run reports). Never delegate what
a single tool call answers; never spawn for trivial asks.

## Open decisions left to the builder

Exact slide copy, visual treatment, and template field wording — settled
during the build below and recorded in the plan.
