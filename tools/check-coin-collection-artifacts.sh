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
  tools/check-coin-collection-artifacts.sh

Runs the current artifact gates for Coin Collection:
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
  if [[ $# -ne 0 ]]; then
    usage
    exit 1
  fi

  run_gate \
    "Task Pack Alignment" \
    bash tools/check-task-pack-alignment.sh \
      docs/coin-collection-agent-task-pack.md \
      docs/examples/coin-collection-task-pack-example.json

  run_gate \
    "Validation Report Alignment" \
    bash tools/check-validation-report-alignment.sh \
      docs/coin-collection-validation-report.md \
      docs/examples/coin-collection-validation-report-example.json

  echo
  echo "Overall Summary:"
  echo "  PASS: $PASS_COUNT"
  echo "  FAIL: $FAIL_COUNT"

  if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
  fi
}

main "$@"
