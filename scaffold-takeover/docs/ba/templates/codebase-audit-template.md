<!-- Copy to docs/ba/audit/INIT-###-audit.md. Takeover T0.
     Factual inventory only — no redesign proposals yet. -->

# INIT-### Codebase Audit

**Codebase:** <name/repo> · **Audited:** YYYY-MM-DD · **Auditor:** <agent/human>
**Baseline commit:** `<hash>` (untouched import) · **Known-good tag:** `<tag|none>`

## 1. Stack & entry points

| Item | Value |
| --- | --- |
| Language / framework | |
| Entry points | |
| Build command | |
| Run command | |
| Test command(s) | |
| Env required (names only, no secrets) | |

## 2. Reachable surface

| Route / screen | Purpose | Auth required |
| --- | --- | --- |

## 3. Data & integrations

| Store / external call | Used for | Notes |
| --- | --- | --- |

## 4. Git history snapshot

- Repo age / last commit / activity:
- Branches & deployment flow:
- Last deploy & rollback path (`<command>`):

## 5. Risk hotspots

| Hotspot | Why risky (no tests? god file? flaky CI?) | Severity |
| --- | --- | --- |

## 6. Dead code & unreachable states

-

## Audit checklist

- [ ] Baseline commit exists (`chore: baseline import of existing code`)
- [ ] Every reachable route inventoried
- [ ] Build/run/test commands actually run once, results pasted
- [ ] Secrets redacted — names only
