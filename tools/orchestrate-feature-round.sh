#!/usr/bin/env bash

set -euo pipefail

TMP_DIR=""

usage() {
  cat <<'EOF'
Usage:
  tools/orchestrate-feature-round.sh <feature> <round> [--write]

Examples:
  tools/orchestrate-feature-round.sh coin-collection round-01
  tools/orchestrate-feature-round.sh coin-collection round-01 --write

Reads the current feature runtime artifacts, runs gates, determines the current
phase and next action, and optionally writes the decision back to runtime files.
EOF
}

cleanup() {
  if [[ -n "${TMP_DIR:-}" && -d "${TMP_DIR:-}" ]]; then
    rm -rf "$TMP_DIR"
  fi
}

json_get() {
  local path=$1
  local query=$2
  jq -r "$query" "$path"
}

json_get_optional() {
  local path=$1
  local query=$2
  jq -r "$query // empty" "$path"
}

append_run_log() {
  local run_log=$1
  local timestamp=$2
  local phase=$3
  local next_action=$4
  local pre_execution_gate=$5
  local pre_reconciliation_gate=$6
  local artifact_health_gate=$7
  local project_rule_gate=$8

  cat >> "$run_log" <<EOF

## Orchestrator Update $timestamp

- Phase: \`$phase\`
- Pre-execution gate: \`$pre_execution_gate\`
- Pre-reconciliation gate: \`$pre_reconciliation_gate\`
- Artifact health gate: \`$artifact_health_gate\`
- Project rule gate: \`$project_rule_gate\`
- Next action: $next_action
EOF
}

sync_run_log_sections() {
  local run_log=$1
  local pre_execution_gate=$2
  local pre_reconciliation_gate=$3
  local artifact_health_gate=$4
  local project_rule_gate=$5
  local next_action=$6

  awk \
    -v pre_execution_gate="$pre_execution_gate" \
    -v pre_reconciliation_gate="$pre_reconciliation_gate" \
    -v artifact_health_gate="$artifact_health_gate" \
    -v project_rule_gate="$project_rule_gate" \
    -v next_action="$next_action" \
    '
      function checkbox(value) {
        return value == "passed" ? "x" : " "
      }

      /^## Gates$/ {
        print
        print ""
        print "- [" checkbox(pre_execution_gate) "] Pre-execution gate passed"
        print "- [" checkbox(pre_reconciliation_gate) "] Pre-reconciliation gate passed"
        print "- [" checkbox(artifact_health_gate) "] Artifact health gate passed"
        print "- [" checkbox(project_rule_gate) "] Project rule gate passed"
        in_gates = 1
        next
      }

      in_gates && /^## / {
        in_gates = 0
      }

      in_gates {
        next
      }

      /^## Next Action$/ {
        print
        print ""
        print "- " next_action
        in_next = 1
        next
      }

      in_next && /^## / {
        in_next = 0
      }

      in_next {
        next
      }

      {
        print
      }
    ' "$run_log" > "${TMP_DIR}/run-log.md"

  mv "${TMP_DIR}/run-log.md" "$run_log"
}

main() {
  if [[ $# -lt 2 || $# -gt 3 ]]; then
    usage
    exit 1
  fi

  local feature=$1
  local round=$2
  local write_mode=false
  if [[ $# -eq 3 ]]; then
    if [[ "$3" != "--write" ]]; then
      usage
      exit 1
    fi
    write_mode=true
  fi

  local task_pack_doc="docs/${feature}-agent-task-pack.md"
  local task_pack_json="docs/examples/${feature}-task-pack-example.json"
  local validation_doc="docs/${feature}-validation-report.md"
  local validation_json="docs/examples/${feature}-validation-report-example.json"
  local runtime_dir="output/agent-runs/${feature}/${round}"
  local status_path="${runtime_dir}/status.json"
  local run_log_path="${runtime_dir}/run-log.md"
  local runtime_task_pack="${runtime_dir}/task-pack.json"
  local runtime_validation="${runtime_dir}/validation-report.json"
  local runtime_reconciliation="${runtime_dir}/reconciliation.json"

  local required_paths=(
    "$task_pack_doc"
    "$task_pack_json"
    "$validation_doc"
    "$validation_json"
    "$status_path"
    "$run_log_path"
    "$runtime_task_pack"
    "$runtime_validation"
    "$runtime_reconciliation"
  )

  local path
  for path in "${required_paths[@]}"; do
    if [[ ! -f "$path" ]]; then
      echo "Missing required file: $path" >&2
      exit 1
    fi
  done

  TMP_DIR=$(mktemp -d)
  trap cleanup EXIT

  local pre_execution_gate="failed"
  local pre_reconciliation_gate="failed"
  local artifact_health_gate="failed"
  local project_rule_gate="skipped"

  if bash tools/check-task-pack-alignment.sh "$task_pack_doc" "$task_pack_json" >"${TMP_DIR}/task-pack-gate.log" 2>&1; then
    pre_execution_gate="passed"
  fi

  if bash tools/check-validation-report-alignment.sh "$validation_doc" "$validation_json" >"${TMP_DIR}/validation-gate.log" 2>&1; then
    pre_reconciliation_gate="passed"
  fi

  if bash tools/check-feature-artifacts.sh \
    "$task_pack_doc" \
    "$task_pack_json" \
    "$validation_doc" \
    "$validation_json" >"${TMP_DIR}/artifact-health-gate.log" 2>&1; then
    artifact_health_gate="passed"
  fi

  local unity_project_path=""
  unity_project_path=$(json_get_optional "$runtime_task_pack" '.unity_project_path')
  if [[ -z "$unity_project_path" ]]; then
    unity_project_path=$(json_get_optional "$runtime_task_pack" '.project_path')
  fi

  if [[ -n "$unity_project_path" ]]; then
    if bash tools/check-douyin-vworld-project.sh --mode project "$unity_project_path" >"${TMP_DIR}/project-rule-gate.log" 2>&1; then
      project_rule_gate="passed"
    else
      project_rule_gate="failed"
    fi
  fi

  local runtime_status
  runtime_status=$(json_get "$status_path" '.status')
  local validation_status
  validation_status=$(json_get "$runtime_validation" '.summary.status')
  local source_root_cause_level=""
  source_root_cause_level=$(json_get_optional "$runtime_validation" '.root_cause.level')
  local source_rules_json="[]"
  source_rules_json=$(jq -c '
    [
      .checks[]?.violated_rules[]?,
      .deviations[]?.violated_rules[]?
    ] | unique
  ' "$runtime_validation")
  local reconciliation_decision
  reconciliation_decision=$(json_get "$runtime_reconciliation" '.decision')
  local completed_roles_count
  completed_roles_count=$(jq '[.dispatch | to_entries[] | select(.value.delivery_status == "completed")] | length' "$status_path")

  local in_progress_role=""
  in_progress_role=$(jq -r '
    .dispatch
    | to_entries[]
    | select(.key != "orchestrator")
    | select(.value.delivery_status == "in_progress")
    | .key
  ' "$status_path" | head -n 1)

  local current_phase=""
  if [[ "$pre_execution_gate" != "passed" || "$artifact_health_gate" != "passed" || "$project_rule_gate" == "failed" ]]; then
    current_phase="blocked"
  elif [[ "$runtime_status" == "completed" ]]; then
    current_phase="completed"
  elif [[ "$validation_status" != "pending" && "$reconciliation_decision" == "pending" ]]; then
    current_phase="reconciling"
  elif [[ -n "$in_progress_role" ]]; then
    current_phase="in_progress"
  elif [[ "$runtime_status" == "in_progress" || "$completed_roles_count" -gt 0 ]]; then
    current_phase="in_progress"
  elif [[ "$pre_execution_gate" == "passed" ]]; then
    current_phase="ready_to_start"
  else
    current_phase="blocked"
  fi

  local next_action=""
  local decision=""

  if [[ "$current_phase" == "blocked" ]]; then
    next_action="Fix artifact gates before dispatch"
    decision="fix_then_repeat"
  elif [[ "$current_phase" == "completed" ]]; then
    next_action="Review reconciliation output and start the next round"
    decision="$reconciliation_decision"
  elif [[ "$current_phase" == "reconciling" ]]; then
    local blocking_count
    blocking_count=$(json_get "$runtime_validation" '.summary.blocking_count')
    if [[ "$validation_status" == "pass" && "$blocking_count" == "0" ]]; then
      decision="advance"
      next_action="Advance to the next phase or next feature slice"
    else
      decision="fix_then_repeat"
      next_action="Generate follow-up tasks from validation deviations"
    fi
  elif [[ "$current_phase" == "in_progress" && -n "$in_progress_role" ]]; then
    local current_task
    current_task=$(jq -r --arg role "$in_progress_role" '
      .tasks[]
      | select(.role == $role)
      | .task_id
    ' "$runtime_task_pack" | head -n 1)
    next_action="Wait for ${in_progress_role} to complete ${current_task}"
    decision="pending"
  else
    local next_ready
    next_ready=$(jq -r '
      .tasks[]
      | [.task_id, .role]
      | @tsv
    ' "$runtime_task_pack" | while IFS=$'\t' read -r task_id role; do
      role_status=$(jq -r --arg role "$role" '.dispatch[$role].delivery_status' "$status_path")
      if [[ "$role_status" == "ready" || "$role_status" == "pending" ]]; then
        deps_ok=true
        while IFS= read -r dep_id; do
          [[ -z "$dep_id" ]] && continue
          dep_role=$(jq -r --arg dep_id "$dep_id" '.tasks[] | select(.task_id == $dep_id) | .role' "$runtime_task_pack")
          dep_status=$(jq -r --arg dep_role "$dep_role" '.dispatch[$dep_role].delivery_status' "$status_path")
          if [[ "$dep_status" != "completed" ]]; then
            deps_ok=false
            break
          fi
        done < <(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .depends_on[]?' "$runtime_task_pack")

        if [[ "$deps_ok" == true ]]; then
          printf '%s\t%s\n' "$task_id" "$role"
          break
        fi
      fi
    done)

    if [[ -n "$next_ready" ]]; then
      local next_task_id next_role
      next_task_id=$(printf '%s' "$next_ready" | cut -f1)
      next_role=$(printf '%s' "$next_ready" | cut -f2)
      next_action="Dispatch ${next_task_id} to ${next_role}"
      decision="pending"
    else
      next_action="No ready tasks found; inspect runtime state for blockers"
      decision="fix_then_repeat"
    fi
  fi

  echo "Feature: $feature"
  echo "Round: $round"
  echo "Current phase: $current_phase"
  echo "Pre-execution gate: $pre_execution_gate"
  echo "Pre-reconciliation gate: $pre_reconciliation_gate"
  echo "Artifact health gate: $artifact_health_gate"
  echo "Project rule gate: $project_rule_gate"
  echo "Validation status: $validation_status"
  if [[ -n "$source_root_cause_level" ]]; then
    echo "Source root cause level: $source_root_cause_level"
  fi
  echo "Source rules: $source_rules_json"
  echo "Reconciliation decision: $reconciliation_decision"
  echo "Next action: $next_action"
  if [[ "$decision" != "pending" ]]; then
    echo "Decision: $decision"
  fi

  if [[ "$write_mode" == true ]]; then
    local timestamp
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    jq \
      --arg current_phase "$current_phase" \
      --arg pre_execution_gate "$pre_execution_gate" \
      --arg pre_reconciliation_gate "$pre_reconciliation_gate" \
      --arg artifact_health_gate "$artifact_health_gate" \
      --arg project_rule_gate "$project_rule_gate" \
      --arg next_action "$next_action" \
      --arg orchestrator_status "$( [[ "$current_phase" == "completed" ]] && echo completed || echo in_progress )" \
      --arg orchestrator_capability "$( [[ "$decision" == "advance" || "$decision" == "fix_then_repeat" || "$decision" == "escalate" ]] && echo verified || echo partially_verified )" \
      '
        .status = $current_phase
        | .pre_execution_gate = $pre_execution_gate
        | .pre_reconciliation_gate = $pre_reconciliation_gate
        | .artifact_health_gate = $artifact_health_gate
        | .project_rule_gate = $project_rule_gate
        | .next_action = $next_action
        | .dispatch.orchestrator.delivery_status = $orchestrator_status
        | .dispatch.orchestrator.capability_status = $orchestrator_capability
      ' "$status_path" > "${TMP_DIR}/status.json"
    mv "${TMP_DIR}/status.json" "$status_path"

    if [[ "$current_phase" == "reconciling" && "$decision" != "pending" ]]; then
      local root_cause_applied="false"
      if [[ -n "$source_root_cause_level" && "$source_root_cause_level" != "unknown" ]]; then
        root_cause_applied="true"
      fi

      jq \
        --arg decision "$decision" \
        --arg source_root_cause_level "$source_root_cause_level" \
        --argjson source_rules "$source_rules_json" \
        --argjson root_cause_applied "$root_cause_applied" \
        '
          .decision = $decision
          | if $source_root_cause_level != "" then
              .source_root_cause_level = $source_root_cause_level
            else
              .
            end
          | .source_rules = $source_rules
          | .root_cause_applied = $root_cause_applied
        ' "$runtime_reconciliation" > "${TMP_DIR}/reconciliation.json"
      mv "${TMP_DIR}/reconciliation.json" "$runtime_reconciliation"
    fi

    sync_run_log_sections \
      "$run_log_path" \
      "$pre_execution_gate" \
      "$pre_reconciliation_gate" \
      "$artifact_health_gate" \
      "$project_rule_gate" \
      "$next_action"

    append_run_log \
      "$run_log_path" \
      "$timestamp" \
      "$current_phase" \
      "$next_action" \
      "$pre_execution_gate" \
      "$pre_reconciliation_gate" \
      "$artifact_health_gate" \
      "$project_rule_gate"
  fi
}

main "$@"
