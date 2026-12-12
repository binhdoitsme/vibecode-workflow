# INIT-001 Codebase Audit (worked example)

**Codebase:** <your existing app> · **Audited:** YYYY-MM-DD
**Baseline commit:** `<hash>` (`chore: baseline import of existing code`)

## 1. Stack & entry points

| Item | Value |
| --- | --- |
| Language / framework | <e.g. Next.js App Router — fill from reality> |
| Entry points | `app/…` |
| Build / Run / Test | `<commands you actually ran>` |

## 2. Reachable surface

| Route / screen | Purpose | Auth |
| --- | --- | --- |
| `/reconcile` | Payout reconciliation (FEAT-001) | Ops lead only |

## 3. Risk hotspots

| Hotspot | Why risky | Severity |
| --- | --- | --- |
| Reconcile run logic | No tests before takeover | High |

## 4. Next steps (T1–T3)

- [ ] T1: reverse-build FEAT-001 packet from observed behaviour
- [ ] T2: screenshot/label `/reconcile` screens (AC-001…004)
- [ ] T3: characterization suite green on baseline
