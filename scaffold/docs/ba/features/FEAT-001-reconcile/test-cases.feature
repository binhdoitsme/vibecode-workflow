# language: en
# FEAT-001 human-readable test cases — BA/QA review THIS file.
# Executable layer: tests/e2e/reconcile.spec.ts (generated, Phase 3).
Feature: FEAT-001 1-click payout reconciliation
  As an Ops lead
  I want to run reconciliation in one click
  So that payouts match sales

  Background:
    Given sales for today are synced
    And I am signed in as Ops lead

  @TC-001 @AC-001 @smoke
  Scenario: Run reconciliation shows differences with reasons
    When I click "Run reconciliation"
    Then I see a diffs list
    And each diff shows a reason

  @TC-002 @AC-002
  Scenario: No sales today shows the empty state
    Given no sales today
    When I click "Run reconciliation"
    Then I see "Nothing to reconcile"

  @TC-003 @AC-003
  Scenario: User without permission cannot run reconciliation
    Given I am signed in without the "reconcile:run" permission
    When I open "Reconcile"
    Then I see an access-denied message
    And the "Run reconciliation" button is not shown

  @TC-004 @AC-004
  Scenario: Sync failure shows a banner with Retry and no partial diffs
    Given the sales sync has failed
    When I click "Run reconciliation"
    Then I see an error banner
    And a "Retry" button
    And no partial diffs are shown
