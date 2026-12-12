<!-- Copy to docs/ba/features/FEAT-###-<slug>/acceptance-criteria.md.
     One AC = one testable behaviour. Every AC becomes ≥1 Playwright test. -->

# FEAT-### Acceptance Criteria

## AC-001: <short behaviour title> (US-###)

- **Given** <precondition / starting state>
- **When** <actor action>
- **Then** <observable outcome>
- **And** <additional observable outcome>

**Edge cases:**
- <boundary: empty, maximum, duplicate, expired…>

**Error cases:**
- <failure → expected message/behaviour>

## AC-002: …

- **Given** …
- **When** …
- **Then** …
- **And** …

**Edge cases:** …
**Error cases:** …

## AC coverage checklist

- [ ] Every `US-###` has ≥1 AC
- [ ] Happy path, empty state, error path, and permission case per story
- [ ] Each AC is observable in the UI (Playwright can assert it)
- [ ] No AC requires reading code to verify
