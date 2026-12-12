<!-- Human-readable test cases (Gherkin). Copy to
     docs/ba/features/FEAT-###-<slug>/test-cases.feature
     BA/QA review THIS file; Playwright .spec.ts code is generated from it (Phase 3). -->

# language: en
Feature: FEAT-### <feature name>
  As a <persona>
  I want <capability>
  So that <outcome>

  Background:
    Given <common precondition for all scenarios>

  # One scenario per AC. Tags carry the traceability IDs:
  #   @TC-###  test-case ID      @AC-###  acceptance criterion
  #   @smoke / @regression       suite tags (optional)
  @TC-001 @AC-001 @smoke
  Scenario: <happy-path behaviour in plain words>
    Given <precondition>
    When <action the user takes>
    Then <observable result>
    And <additional observable result>

  @TC-002 @AC-002
  Scenario: <edge case — empty / boundary>
    Given <edge precondition>
    When <action>
    Then <expected empty/boundary result>

  @TC-003 @AC-003
  Scenario: <error case — permission / failure>
    Given <error precondition>
    When <action>
    Then <expected error result>

## Review checklist (BA/QA gate — review the .feature, not the code)

- [ ] Every `AC-###` has ≥1 `@TC-###` scenario
- [ ] Steps use UI-visible words (buttons, messages) the user actually sees
- [ ] Expected results are observable — no "system works correctly"
- [ ] Data variations use Examples tables where a value changes the outcome
- [ ] Playwright spec file exists per scenario, titled with its `@AC-###`

## Worked example

Canonical FEAT-001 walkthrough: `tests/e2e/reconcile.feature.template`
(AC-001 diffs · AC-002 empty · AC-003 permission · AC-004 sync failure).
