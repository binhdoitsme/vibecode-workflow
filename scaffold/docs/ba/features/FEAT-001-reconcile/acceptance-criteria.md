# FEAT-001 Acceptance Criteria

## AC-001: Run reconciliation shows diffs with reasons (US-001)

- **Given** sales for today are synced
- **When** the Ops lead clicks "Run reconciliation"
- **Then** a diffs list appears
- **And** each diff shows a reason

**Edge:** zero diffs → "All matched" state.
**Error:** sync failed → AC-004 banner, no partial diffs.

## AC-002: No sales today shows the empty state (US-001)

- **Given** no sales today
- **When** the Ops lead clicks "Run reconciliation"
- **Then** the empty state "Nothing to reconcile" appears

**Edge:** sales exist but all matched → AC-001 edge state, not this one.

## AC-003: No permission — access denied (US-001)

- **Given** a signed-in user without the `reconcile:run` permission
- **When** they open "Reconcile"
- **Then** an access-denied message appears
- **And** the Run button is not shown

**Edge:** permission granted mid-session → refresh restores Run.
**Error:** sync failed → AC-004.

## AC-004: Sync failed — banner + Retry (US-001)

- **Given** the sales sync has failed
- **When** the Ops lead clicks "Run reconciliation"
- **Then** an error banner appears with a "Retry" button
- **And** no partial diffs are shown

**Edge:** Retry succeeds → AC-001 diffs appear.
