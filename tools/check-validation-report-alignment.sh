#!/usr/bin/env bash

set -euo pipefail

TMP_DIR=""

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

extract_doc_rule_ids() {
  local doc_path=$1
  rg -o 'DVR-RULE-[A-Z]+-[0-9]+' "$doc_path" | sort -u || true
}

usage() {
  cat <<'EOF'
Usage:
  tools/check-validation-report-alignment.sh <validation-report-doc.md> <validation-report.json>

Checks minimum alignment between:
  - a human-readable validation report markdown doc
  - a structured validation report JSON file

Current checks:
  - basic info alignment
  - summary alignment
  - root_cause alignment (when present)
  - check_id coverage
  - deviation_id coverage
  - deviation root_cause_level coverage (when present)
  - violated_rules coverage (when present)
  - action_id coverage
EOF
}

require_jq() {
  if ! command -v jq >/dev/null 2>&1; then
    echo "jq is required but not installed." >&2
    exit 2
  fi
}

extract_doc_field() {
  local doc_path=$1
  local key=$2
  awk -v key="$key" '
    index($0, "| `" key "` |") > 0 {
      n = split($0, parts, "|")
      if (n >= 4) {
        val = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
        gsub(/`/, "", val)
        print val
        exit
      }
    }
  ' "$doc_path"
}

extract_doc_ids() {
  local doc_path=$1
  local prefix=$2
  awk -v prefix="$prefix" '
    index($0, "| `" prefix) > 0 {
      split($0, parts, "`")
      if (length(parts) >= 4) {
        print parts[4]
      }
    }
  ' "$doc_path"
}

extract_doc_bullets_after_heading() {
  local doc_path=$1
  local heading=$2
  awk -v heading="$heading" '
    $0 == heading {
      in_section = 1
      next
    }

    in_section && /^- / {
      line = $0
      sub(/^- /, "", line)
      gsub(/`/, "", line)
      seen_bullet = 1
      print line
      next
    }

    in_section && seen_bullet {
      exit
    }
  ' "$doc_path"
}

extract_doc_deviation_root_cause_levels() {
  local doc_path=$1
  awk '
    index($0, "| `root_cause_level` |") > 0 {
      n = split($0, parts, "|")
      if (n >= 4) {
        val = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
        gsub(/`/, "", val)
        print val
      }
    }
  ' "$doc_path"
}

main() {
  if [[ $# -ne 2 ]]; then
    usage
    exit 1
  fi

  local doc_path=$1
  local json_path=$2

  [[ -f "$doc_path" ]] || { echo "Validation report doc not found: $doc_path" >&2; exit 1; }
  [[ -f "$json_path" ]] || { echo "Validation report json not found: $json_path" >&2; exit 1; }

  require_jq

  local report_id_doc feature_doc phase_doc source_contract_doc source_task_pack_doc
  report_id_doc=$(extract_doc_field "$doc_path" "report_id")
  feature_doc=$(extract_doc_field "$doc_path" "feature")
  phase_doc=$(extract_doc_field "$doc_path" "phase")
  source_contract_doc=$(extract_doc_field "$doc_path" "source_contract")
  source_task_pack_doc=$(extract_doc_field "$doc_path" "source_task_pack")

  local report_id_json feature_json phase_json source_contract_json source_task_pack_json
  report_id_json=$(jq -r '.report_id' "$json_path")
  feature_json=$(jq -r '.feature' "$json_path")
  phase_json=$(jq -r '.phase' "$json_path")
  source_contract_json=$(jq -r '.source_contract' "$json_path")
  source_task_pack_json=$(jq -r '.source_task_pack' "$json_path")

  echo "Checking validation report alignment:"
  echo "  doc:  $doc_path"
  echo "  json: $json_path"

  [[ "$report_id_doc" == "$report_id_json" ]] && pass "report_id aligned" || fail "report_id mismatch"
  [[ "$feature_doc" == "$feature_json" ]] && pass "feature aligned" || fail "feature mismatch"
  [[ "$phase_doc" == "$phase_json" ]] && pass "phase aligned" || fail "phase mismatch"
  [[ "$source_contract_doc" == "$source_contract_json" ]] && pass "source_contract aligned" || fail "source_contract mismatch"
  [[ "$source_task_pack_doc" == "$source_task_pack_json" ]] && pass "source_task_pack aligned" || fail "source_task_pack mismatch"

  local status_doc blocking_count_doc non_blocking_count_doc passed_count_doc
  status_doc=$(extract_doc_field "$doc_path" "status")
  blocking_count_doc=$(extract_doc_field "$doc_path" "blocking_count")
  non_blocking_count_doc=$(extract_doc_field "$doc_path" "non_blocking_count")
  passed_count_doc=$(extract_doc_field "$doc_path" "passed_count")

  local status_json blocking_count_json non_blocking_count_json passed_count_json
  status_json=$(jq -r '.summary.status' "$json_path")
  blocking_count_json=$(jq -r '.summary.blocking_count|tostring' "$json_path")
  non_blocking_count_json=$(jq -r '.summary.non_blocking_count|tostring' "$json_path")
  passed_count_json=$(jq -r '.summary.passed_count|tostring' "$json_path")

  [[ "$status_doc" == "$status_json" ]] && pass "summary.status aligned" || fail "summary.status mismatch"
  [[ "$blocking_count_doc" == "$blocking_count_json" ]] && pass "summary.blocking_count aligned" || fail "summary.blocking_count mismatch"
  [[ "$non_blocking_count_doc" == "$non_blocking_count_json" ]] && pass "summary.non_blocking_count aligned" || fail "summary.non_blocking_count mismatch"
  [[ "$passed_count_doc" == "$passed_count_json" ]] && pass "summary.passed_count aligned" || fail "summary.passed_count mismatch"

  local root_cause_level_doc root_cause_judgement_doc
  root_cause_level_doc=$(extract_doc_field "$doc_path" "level")
  root_cause_judgement_doc=$(extract_doc_field "$doc_path" "judgement")

  local root_cause_level_json root_cause_judgement_json
  root_cause_level_json=$(jq -r '.root_cause.level // empty' "$json_path")
  root_cause_judgement_json=$(jq -r '.root_cause.judgement // empty' "$json_path")

  if [[ -n "$root_cause_level_doc" || -n "$root_cause_level_json" ]]; then
    [[ "$root_cause_level_doc" == "$root_cause_level_json" ]] && pass "root_cause.level aligned" || fail "root_cause.level mismatch"
  fi

  if [[ -n "$root_cause_judgement_doc" || -n "$root_cause_judgement_json" ]]; then
    [[ "$root_cause_judgement_doc" == "$root_cause_judgement_json" ]] && pass "root_cause.judgement aligned" || fail "root_cause.judgement mismatch"
  fi

  TMP_DIR=$(mktemp -d)
  trap 'rm -rf "$TMP_DIR"' EXIT

  extract_doc_ids "$doc_path" "check_id" | sort > "$TMP_DIR/doc_checks.txt"
  extract_doc_ids "$doc_path" "deviation_id" | sort > "$TMP_DIR/doc_deviations.txt"
  extract_doc_ids "$doc_path" "action_id" | sort > "$TMP_DIR/doc_actions.txt"
  extract_doc_bullets_after_heading "$doc_path" "已核对前提：" | sort > "$TMP_DIR/doc_root_cause_preconditions.txt"
  extract_doc_deviation_root_cause_levels "$doc_path" | sort > "$TMP_DIR/doc_deviation_root_cause_levels.txt"
  extract_doc_rule_ids "$doc_path" | sort > "$TMP_DIR/doc_rule_ids.txt"

  jq -r '.checks[].check_id' "$json_path" | sort > "$TMP_DIR/json_checks.txt"
  jq -r '.deviations[].deviation_id' "$json_path" | sort > "$TMP_DIR/json_deviations.txt"
  jq -r '.recommended_actions[].action_id' "$json_path" | sort > "$TMP_DIR/json_actions.txt"
  jq -r '.root_cause.preconditions_checked[]?' "$json_path" | sort > "$TMP_DIR/json_root_cause_preconditions.txt"
  jq -r '.deviations[].root_cause_level?' "$json_path" | sed '/^null$/d' | sed '/^$/d' | sort > "$TMP_DIR/json_deviation_root_cause_levels.txt"
  jq -r '[.checks[].violated_rules[]?, .deviations[].violated_rules[]?] | .[]' "$json_path" | sort -u > "$TMP_DIR/json_rule_ids.txt"

  diff -u "$TMP_DIR/doc_checks.txt" "$TMP_DIR/json_checks.txt" >/dev/null && pass "check_id coverage aligned" || fail "check_id coverage mismatch"
  diff -u "$TMP_DIR/doc_deviations.txt" "$TMP_DIR/json_deviations.txt" >/dev/null && pass "deviation_id coverage aligned" || fail "deviation_id coverage mismatch"
  diff -u "$TMP_DIR/doc_actions.txt" "$TMP_DIR/json_actions.txt" >/dev/null && pass "action_id coverage aligned" || fail "action_id coverage mismatch"

  if [[ -s "$TMP_DIR/doc_root_cause_preconditions.txt" || -s "$TMP_DIR/json_root_cause_preconditions.txt" ]]; then
    diff -u "$TMP_DIR/doc_root_cause_preconditions.txt" "$TMP_DIR/json_root_cause_preconditions.txt" >/dev/null \
      && pass "root_cause.preconditions_checked aligned" \
      || fail "root_cause.preconditions_checked mismatch"
  fi

  if [[ -s "$TMP_DIR/doc_deviation_root_cause_levels.txt" || -s "$TMP_DIR/json_deviation_root_cause_levels.txt" ]]; then
    diff -u "$TMP_DIR/doc_deviation_root_cause_levels.txt" "$TMP_DIR/json_deviation_root_cause_levels.txt" >/dev/null \
      && pass "deviation root_cause_level coverage aligned" \
      || fail "deviation root_cause_level coverage mismatch"
  fi

  if [[ -s "$TMP_DIR/doc_rule_ids.txt" || -s "$TMP_DIR/json_rule_ids.txt" ]]; then
    diff -u "$TMP_DIR/doc_rule_ids.txt" "$TMP_DIR/json_rule_ids.txt" >/dev/null \
      && pass "violated_rules coverage aligned" \
      || fail "violated_rules coverage mismatch"
  fi

  echo
  echo "Summary:"
  echo "  PASS: $PASS_COUNT"
  echo "  FAIL: $FAIL_COUNT"

  if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
  fi
}

main "$@"
