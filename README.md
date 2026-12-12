# Vibe Coding Workflow — BA + Testing First

A slideshow-driven workflow for vibe-coding software when your superpower
is business analysis and testing, not engineering.

**Start here:** open [`slides/index.html`](slides/index.html) in any
browser (no build step, works offline). Arrow keys / space to move,
`←`/`→` buttons on screen, `#slide-N` links to a specific slide.

## The loop (every feature, no skipping)

Template (product initiative **or** feature request) → BA docs
(stories + acceptance criteria) → UI prototype → Playwright tests first
(UI-driven TDD via Playwright MCP) → minimal full-stack prototype
(Next.js worked example) → verify + report.

Every iteration outputs all seven: **progress, BA docs, prototype, human-readable
test cases (Gherkin) + Playwright code, executable code, git commits** (one commit per phase — `CLAUDE.md` §12). `CLAUDE.md` is the enforceable version of this.

## Repository map

| Path | What |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Agent contract: loop, artifacts, skills, tiers, Git (§12), Definition of Done |
| [`slides/index.html`](slides/index.html) | The deck (17 slides) |
| [`slides/doc-assign.html`](slides/doc-assign.html) | Companion deck (9 slides): assign each doc type to AI — copy-paste prompts, review loop |
| [`slides/takeover.html`](slides/takeover.html) | Takeover deck (9 slides): existing code — baseline → audit → reverse docs → characterization tests → safe change |
| [`scaffold/`](scaffold/) | Copy-paste starter for new projects: starter `CLAUDE.md` + templates + FEAT-001 example + `.gitignore` — `cp -R scaffold/. <new-project>/` |
| [`scaffold-takeover/`](scaffold-takeover/) | Take over existing code: baseline commit → audit → reverse BA docs → characterization tests → safe-change loop (slides/takeover.html) |
| `docs/ba/templates/` | Product-initiative & feature-request templates (+ AC, traceability, progress-log, Gherkin test cases) |
| `docs/ba/initiatives/` | `INIT-###-<slug>.md` — one per product initiative |
| `docs/ba/features/` | `FEAT-###-<slug>/` — brief, stories, ACs, traceability, progress log per feature |
| `prototypes/ui/` | Clickable UI prototypes per feature |
| `tests/e2e/` | Playwright specs (generated from `.feature`) + `reconcile.feature.template` |
| `docs/superpowers/specs/` `plans/` | Design doc + implementation plan per workflow/app change |

## Start feature #1

1. Decide: new product or new feature? Copy the matching template from
   `docs/ba/templates/` into `docs/ba/initiatives/` or `docs/ba/features/`.
2. Fill Phase 0–1 (brief, stories, Given/When/Then ACs incl. edge cases).
3. Build/walk the UI prototype in `prototypes/ui/<feature>/`.
4. Write Gherkin test cases (`.feature`, BA/QA-reviewed), generate Playwright specs; run them red.
5. Implement the minimal Next.js code to green; refactor; verify;
   complete the traceability matrix and progress log; commit once per phase.

Skill/model guidance per phase lives in `CLAUDE.md` §6–7 and on the
deck's phase slides (superpowers-led development; Opus/Sonnet/Haiku
tiering to save tokens).

**New project?** `cp -R scaffold/. <new-project>/ && cd <new-project> && git init -b main`
— the scaffold follows the deck exactly and includes a starter `CLAUDE.md`.
