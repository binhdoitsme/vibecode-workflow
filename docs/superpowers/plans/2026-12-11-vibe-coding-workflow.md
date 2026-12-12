# Vibe Coding Workflow Slideshow + Scaffold Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task in this session. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Initiate the repo with CLAUDE.md, a self-contained HTML slideshow teaching the BA→UI-prototype→Playwright-TDD→full-stack loop, two templates (product initiative + feature request), and the supporting scaffold.

**Architecture:** One HTML file with inline CSS/JS (no build, no CDN); Markdown templates under `docs/ba/templates/`; `CLAUDE.md` as the enforceable per-feature contract mirroring the deck.

**Tech Stack:** HTML/CSS/JS (deck), Markdown (docs/templates), Next.js + Playwright named as the worked example stack (no app created in this initiation).

**Spec:** `docs/superpowers/specs/2026-12-11-vibe-coding-workflow-design.md`

## Global Constraints

- Deck must open offline with no external requests (inline everything; fonts system stack only).
- Every phase slide names its skill(s) and its model tier/subagent.
- Repo must not contain a fake Next.js app; `app/` is created at first-feature build time.
- Skill names/counts verified 2026-12-11 via `npx skills find`; counts stay approximate ("~").
- Never hardcode paths outside the repo in shipped files.

## Review Focus

- Slide on phone width: tables/diagrams scroll inside their own containers, page body never scrolls sideways.
- Keyboard navigation + slide counter + hash routing work without JS errors.
- CLAUDE.md vs deck consistency: same loop, same artifacts, same tiers.
- Template cross-references (FEAT→US→AC→TC) resolve to the folders that exist.

---

### Task 1: CLAUDE.md — the agent contract

**Files:**
- Create: `CLAUDE.md`
- Create: `README.md`

**Produces:** Sections — Project identity; The Loop (6 phases); Mandatory artifacts table; Templates (initiative vs feature, when each applies); Skill discipline; Subagent & model tiers; Playwright TDD rules; Done definition.

- [ ] Write `CLAUDE.md` per spec (loop, artifacts, templates, skills, tiers, TDD rules, Definition of Done)
- [ ] Write `README.md` (repo map, how to present, how to start feature #1)
- [ ] Verify: both files exist, cross-refs match folder names in Task 2

### Task 2: BA templates + scaffold folders

**Files:**
- Create: `docs/ba/templates/product-initiative-template.md`
- Create: `docs/ba/templates/feature-request-template.md`
- Create: `docs/ba/templates/acceptance-criteria-template.md`
- Create: `docs/ba/templates/traceability-matrix-template.md`
- Create: `docs/ba/templates/feature-progress-log-template.md`
- Create: `docs/ba/initiatives/.gitkeep`, `docs/ba/features/.gitkeep`, `prototypes/ui/.gitkeep`, `tests/e2e/.gitkeep`
- Create: `tests/e2e/example.spec.ts.template` (Playwright test skeleton tied to AC IDs)

- [ ] Write the five templates with ID schemes (INIT/FEAT/US/AC/TC), checklists, and copy-paste headers
- [ ] Add `.gitkeep` files so empty dirs persist; add example Playwright spec template
- [ ] Verify: every template's folder references exist (`docs/ba/features/FEAT-…/`, `prototypes/ui/`, `tests/e2e/`)

### Task 3: The slideshow

**Files:**
- Create: `slides/index.html`

**Interfaces:**
- Consumes: Task 1 loop/tiers, Task 2 template names/IDs
- Produces: ~16 slides: Title · Why BA+QA is the advantage · The loop at a glance · Phase 0 templates (2 slides: initiative, feature) · Phase 1 BA docs · Phase 2 UI prototype · Phase 3 Playwright TDD · Phase 4 full-stack prototype · Mandatory artifacts · Traceability worked example · Skills map · Subagents & model tiers (token economics) · Risks/anti-patterns · Your first feature (checklist) · Appendix: commands & links

- [ ] Author single-file HTML: token-based light/dark CSS, slide nav (arrows/space/buttons), counter, hash routing (`#slide-3`), responsive stacking, print styles
- [ ] One slide per phase, each with: goal, inputs, outputs, skill chip(s), model-tier chip, subagent note
- [ ] Verify: `grep -c '<section class="slide'` count ≥ 15; no `http://`/`https://` external asset refs except anchor links; inline `node`-free syntax sanity via a quick DOM-less check (file opens, tags balanced)

### Task 4: Verification pass

- [ ] `ls -R` tree matches spec structure
- [ ] Deck: open-check via headless parse (balanced tags), slide count, no external src/href assets
- [ ] CLAUDE.md ↔ deck ↔ templates consistency read-through
- [ ] Report to user with file list and how to present
