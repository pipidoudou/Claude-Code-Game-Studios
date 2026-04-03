#!/usr/bin/env bash

set -euo pipefail

PASS_COUNT=0
FAIL_COUNT=0

pass() {
  printf 'PASS: %s\n' "$1"
  PASS_COUNT=$((PASS_COUNT + 1))
}

fail() {
  printf 'FAIL: %s\n' "$1"
  FAIL_COUNT=$((FAIL_COUNT + 1))
}

usage() {
  cat <<'EOF'
Usage:
  tools/check-feature-artifacts.sh \
    <task-pack-doc.md> \
    <task-pack.json> \
    <validation-report-doc.md> \
    <validation-report.json>

Runs the generic artifact gates for a feature:
  1. task pack alignment gate
  2. validation report alignment gate
EOF
}

run_gate() {
  local label=$1
  shift

  echo
  echo "== $label =="
  if "$@"; then
    pass "$label"
  else
    fail "$label"
  fi
}

main() {
  if [[ $# -ne 4 ]]; then
    usage
    exit 1
  fi

  local task_pack_doc=$1
  local task_pack_json=$2
  local validation_doc=$3
  local validation_json=$4

  run_gate \
    "Task Pack Alignment" \
    bash tools/check-task-pack-alignment.sh \
      "$task_pack_doc" \
      "$task_pack_json"

  run_gate \
    "Validation Report Alignment" \
    bash tools/check-validation-report-alignment.sh \
      "$validation_doc" \
      "$validation_json"

  echo
  echo "Overall Summary:"
  echo "  PASS: $PASS_COUNT"
  echo "  FAIL: $FAIL_COUNT"

  if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
  fi
}

main "$@"
