# <Your project> — scaffold starter

Copy-paste starter for the **BA + Testing vibe-coding workflow**.
Strictly follows the workflow deck (`slides/` in the workflow repo):
6-phase loop, 7 artifacts per iteration, one git commit per phase,
Gherkin-first test cases, Opus/Sonnet/Haiku subagent tiers.

## Start a new project (2 minutes)

```bash
# from the workflow repo root:
cp -R scaffold/. /path/to/new-project/
cd /path/to/new-project
git init -b main
git add -A && git commit -m "chore: initiate project from workflow scaffold"
```

Then:

1. Rename `<Your project>` above; edit `CLAUDE.md` header (the contract — keep the loop).
2. **New product?** Fill `docs/ba/initiatives/` from `docs/ba/templates/product-initiative-template.md`.
   **New feature?** Copy `docs/ba/features/FEAT-001-reconcile/` → `FEAT-###-<slug>/` and rewrite it — or start from `docs/ba/templates/feature-request-template.md`.
3. Run the loop in `CLAUDE.md §3` — commit at every phase gate (`feat(FEAT-###): phase N - …`).

## What's inside

| Path | What |
| --- | --- |
| `CLAUDE.md` | Agent contract: loop, 7 artifacts, skills, tiers, Git §12, Definition of Done |
| `docs/ba/templates/` | Initiative · feature · AC · traceability · progress · Gherkin test-case templates |
| `docs/ba/features/FEAT-001-reconcile/` | Worked example packet (brief · ACs · `.feature` · traceability · progress log) — replace with your FEAT-001 |
| `prototypes/ui/reconcile/index.html` | Phase 2 prototype stub, screens labelled US/AC |
| `tests/e2e/` | `example.spec.ts.template` + `reconcile.feature.template` (Phase 3 two-layer example) |
| `docs/superpowers/specs\|plans/` | Design + plan per workflow/app change |
| `.gitignore` | Ignores `node_modules/`, `.next/`, reports, `.env*` |

`app/` is created at your first feature's Phase 4 (Next.js worked example) — deliberately absent here.

## The loop (every feature, no skipping)

Template → BA docs → UI prototype → Gherkin test cases → Playwright specs (red) →
minimal full-stack code (green) → verify + traceability + progress. **One commit per phase.**
