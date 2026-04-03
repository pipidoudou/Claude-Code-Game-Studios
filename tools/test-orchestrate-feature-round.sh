#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR=${1:-/Users/_work/code/Claude-Code-Game-Studios}
TMP_TEST_ROOT=""
cd "$ROOT_DIR"

PASS_COUNT=0

pass() {
  printf 'PASS: %s\n' "$1"
  PASS_COUNT=$((PASS_COUNT + 1))
}

assert_equals() {
  local actual=$1
  local expected=$2
  local label=$3

  if [[ "$actual" == "$expected" ]]; then
    pass "$label"
  else
    printf 'FAIL: %s\nExpected: %s\nActual: %s\n' "$label" "$expected" "$actual" >&2
    exit 1
  fi
}

cleanup() {
  if [[ -n "${TMP_TEST_ROOT:-}" && -d "${TMP_TEST_ROOT:-}" ]]; then
    rm -rf "$TMP_TEST_ROOT"
  fi
}

assert_contains() {
  local haystack=$1
  local needle=$2
  local label=$3

  if printf '%s' "$haystack" | grep -Fq "$needle"; then
    pass "$label"
  else
    printf 'FAIL: %s\nExpected to find: %s\n' "$label" "$needle" >&2
    exit 1
  fi
}

main() {
  local output
  output=$(bash tools/orchestrate-feature-round.sh coin-collection round-01)

  assert_contains "$output" "Current phase: completed" "phase is completed"
  assert_contains "$output" "Pre-execution gate: passed" "pre-execution gate passes"
  assert_contains "$output" "Pre-reconciliation gate: passed" "pre-reconciliation gate passes"
  assert_contains "$output" "Artifact health gate: passed" "artifact health gate passes"
  assert_contains "$output" "Source root cause level: unity_config" "root cause level is surfaced"
  assert_contains "$output" "Source rules: [\"DVR-RULE-SAMPLE-002\"]" "source rules are surfaced"
  assert_contains "$output" "Next action: Review reconciliation output and start the next round" "next action points to reconciliation follow-up"
  assert_contains "$output" "Decision: fix_then_repeat" "decision reflects current reconciliation"

  TMP_TEST_ROOT=$(mktemp -d)
  trap cleanup EXIT

  mkdir -p "$TMP_TEST_ROOT/docs/examples"
  mkdir -p "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test"
  mkdir -p "$TMP_TEST_ROOT/tools"

  cp docs/coin-collection-agent-task-pack.md "$TMP_TEST_ROOT/docs/"
  cp docs/coin-collection-validation-report.md "$TMP_TEST_ROOT/docs/"
  cp docs/examples/coin-collection-task-pack-example.json "$TMP_TEST_ROOT/docs/examples/"
  cp docs/examples/coin-collection-validation-report-example.json "$TMP_TEST_ROOT/docs/examples/"
  cp tools/orchestrate-feature-round.sh "$TMP_TEST_ROOT/tools/"
  cp tools/check-task-pack-alignment.sh "$TMP_TEST_ROOT/tools/"
  cp tools/check-validation-report-alignment.sh "$TMP_TEST_ROOT/tools/"
  cp tools/check-feature-artifacts.sh "$TMP_TEST_ROOT/tools/"

  cp output/agent-runs/coin-collection/round-01/status.json \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/status.json"
  cp output/agent-runs/coin-collection/round-01/run-log.md \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/run-log.md"
  cp output/agent-runs/coin-collection/round-01/task-pack.json \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/task-pack.json"
  cp output/agent-runs/coin-collection/round-01/validation-report.json \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/validation-report.json"
  cp docs/examples/coin-collection-reconciliation-example.json \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json"

  jq '.summary.status = "concerns"' \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/validation-report.json" \
    > "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/validation-report.tmp"
  mv \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/validation-report.tmp" \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/validation-report.json"

  jq '.status = "in_progress" | .dispatch.orchestrator.delivery_status = "in_progress"' \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/status.json" \
    > "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/status.tmp"
  mv \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/status.tmp" \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/status.json"

  jq '.decision = "pending"' \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json" \
    > "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.tmp"
  mv \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.tmp" \
    "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json"

  output=$(cd "$TMP_TEST_ROOT" && bash tools/orchestrate-feature-round.sh coin-collection round-test --write)
  assert_contains "$output" "Current phase: reconciling" "write mode fixture enters reconciling"

  local written_root_cause written_rules written_applied written_decision
  written_root_cause=$(jq -r '.source_root_cause_level' "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json")
  written_rules=$(jq -c '.source_rules' "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json")
  written_applied=$(jq -r '.root_cause_applied' "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json")
  written_decision=$(jq -r '.decision' "$TMP_TEST_ROOT/output/agent-runs/coin-collection/round-test/reconciliation.json")

  assert_equals "$written_root_cause" "unity_config" "write mode persists source root cause level"
  assert_equals "$written_rules" "[\"DVR-RULE-SAMPLE-002\"]" "write mode persists source rules"
  assert_equals "$written_applied" "true" "write mode marks root cause as applied"
  assert_equals "$written_decision" "fix_then_repeat" "write mode still writes reconciliation decision"

  echo
  echo "Summary: PASS $PASS_COUNT"
}

main "$@"
