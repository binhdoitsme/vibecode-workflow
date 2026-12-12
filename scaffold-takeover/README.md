# <Existing project> — takeover starter

Copy-paste starter for the **"take over an existing codebase"** scenario of
the BA + Testing vibe-coding workflow. Slides: `slides/takeover.html`
(T0 audit → T1 reverse BA docs → T2 UI inventory → T3 characterization
tests → T4 safe-change loop → T5 handover → normal loop forever).

## Install into an existing repo (never overwrites application code)

```bash
# 1) Baseline FIRST — commit the inherited code untouched:
cd /path/to/existing-project
git init -b main   # if not already a repo
git add -A && git commit -m "chore: baseline import of existing code"

# 2) Copy the scaffold in (docs/templates/tests only — app code untouched):
cp -R /path/to/workflow-repo/scaffold-takeover/. .
git add -A && git commit -m "feat(docs): phase 0 - takeover audit setup"
```

## Then run T0–T5 (see CLAUDE.md §3b)

1. **T0 Audit** — fill `docs/ba/audit/INIT-001-audit.md` from `docs/ba/templates/codebase-audit-template.md`.
2. **T1 Reverse BA docs** — rewrite `docs/ba/features/FEAT-001-reconcile/` from observed behaviour; log discrepancies in `known-issues.md`.
3. **T2 UI inventory** — label real screens in `prototypes/ui/` with reverse US/AC IDs.
4. **T3 Characterization** — Playwright golden-master specs (`tests/e2e/characterization.spec.ts.template`), green on untouched code.
5. **T4 Safe change** — one slice at a time; intentional changes update AC + scenario in the same commit.
6. **T5 Handover** — traceability complete, runbook written — then the normal §3 loop.

## What's inside

| Path | What |
| --- | --- |
| `CLAUDE.md` | Takeover contract: T0–T5 loop (§3b) + full greenfield contract (§3–12) |
| `docs/ba/templates/` | audit · known-issues · initiative · feature · AC · traceability · progress · Gherkin |
| `docs/ba/audit/` | Your T0 audit file lives here |
| `docs/ba/features/FEAT-001-reconcile/` | Reverse-built worked-example packet — rewrite from YOUR codebase |
| `prototypes/ui/reconcile/` | UI inventory stub (replace with real screen captures) |
| `tests/e2e/` | characterization + example spec templates, reconcile `.feature` |
