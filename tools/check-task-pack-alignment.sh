#!/usr/bin/env bash

set -euo pipefail

TMP_DIR=""

PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0

pass() {
  printf 'PASS: %s\n' "$1"
  PASS_COUNT=$((PASS_COUNT + 1))
}

warn() {
  printf 'WARN: %s\n' "$1"
  WARN_COUNT=$((WARN_COUNT + 1))
}

fail() {
  printf 'FAIL: %s\n' "$1"
  FAIL_COUNT=$((FAIL_COUNT + 1))
}

usage() {
  cat <<'EOF'
Usage:
  tools/check-task-pack-alignment.sh <task-pack-doc.md> <task-pack.json>

Checks the minimum alignment between:
  - a human-readable task pack markdown doc
  - a structured task pack JSON file

Current checks:
  - task count
  - task_id coverage
  - role alignment
  - goal alignment
  - inputs coverage alignment
  - must_produce coverage alignment
  - handoff_to alignment
  - must_not_change alignment
  - must_follow_rules coverage alignment (when present)
  - validation alignment
  - validation source_rules coverage alignment (when present)
  - success definition alignment

Requires:
  - jq
EOF
}

require_jq() {
  if ! command -v jq >/dev/null 2>&1; then
    echo "jq is required but not installed." >&2
    exit 2
  fi
}

normalize_list_items() {
  printf '%s\n' "$1" \
    | tr '，；、' '\n\n\n' \
    | sed 's/^`//; s/`$//' \
    | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' \
    | sed '/^$/d' \
    | sort \
    | paste -sd'；' -
}

normalize_validation_text() {
  printf '%s' "$1" \
    | sed 's/[“”"]//g' \
    | sed 's/^checker 对//; s/^MCP 回读确认//; s/^契约可回填//; s/^输出//' \
    | sed 's/必须//g' \
    | sed 's/同时//g' \
    | sed 's/[[:space:]]//g'
}

contains_any_alias() {
  local haystack=$1
  shift
  local alias
  for alias in "$@"; do
    if [[ -n "$alias" && "$haystack" == *"$alias"* ]]; then
      return 0
    fi
  done
  return 1
}

check_input_coverage() {
  local doc_text=$1
  local task_id=$2
  local json_path=$3
  local refs
  refs=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .inputs[].ref' "$json_path")
  local ref ok=0
  while IFS= read -r ref; do
    [[ -z "$ref" ]] && continue
    case "$ref" in
      design/gdd/elemental-tycoon.md)
        contains_any_alias "$doc_text" "GDD" "旗舰样本" "设计 foundation" "设计" || return 1
        ok=1
        ;;
      docs/core-system-model.md)
        contains_any_alias "$doc_text" "系统目标" "能力边界" "core system model" "系统模型" || return 1
        ok=1
        ;;
      docs/elemental-tycoon-lua-unity-contract.md)
        contains_any_alias "$doc_text" "contract" "契约" "统一契约" || return 1
        ok=1
        ;;
      docs/elemental-tycoon-agent-task-pack.md)
        contains_any_alias "$doc_text" "task pack" "任务包" || return 1
        ok=1
        ;;
      */CoinCollection-GDD.md)
        contains_any_alias "$doc_text" "GDD" "玩法需求" || return 1
        ok=1
        ;;
      docs/coin-collection-lua-unity-contract.md)
        contains_any_alias "$doc_text" "Coin Collection 契约" "契约" || return 1
        ok=1
        ;;
      tools/check-douyin-vworld-project.sh)
        contains_any_alias "$doc_text" "checker 规则" "checker" "规则" || return 1
        ok=1
        ;;
      Assets/Scenes/SampleScene.unity)
        contains_any_alias "$doc_text" "SampleScene" "当前 SampleScene 基线" "场景" || return 1
        ok=1
        ;;
      "checker + mcp readback")
        contains_any_alias "$doc_text" "checker" "MCP" "回读" "偏差清单" || return 1
        ok=1
        ;;
      playable-build-brief)
        contains_any_alias "$doc_text" "playable build" "playtest" "主路径" "playable" || return 1
        ok=1
        ;;
      validation-report)
        contains_any_alias "$doc_text" "validation report" "validation" "deviations" || return 1
        ok=1
        ;;
      qa-playtest-report)
        contains_any_alias "$doc_text" "QA" "playtest" "回归矩阵" || return 1
        ok=1
        ;;
      coin.phase1.validation-report)
        contains_any_alias "$doc_text" "T5 验证报告" "验证报告" || return 1
        ok=1
        ;;
      *)
        :
        ;;
    esac
  done <<< "$refs"
  [[ "$ok" -eq 1 ]]
}

check_output_coverage() {
  local doc_text=$1
  local task_id=$2
  local json_path=$3
  local refs
  refs=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .must_produce[].ref' "$json_path")
  local ref ok=0
  while IFS= read -r ref; do
    [[ -z "$ref" ]] && continue
    case "$ref" in
      "round-01 scope frame")
        contains_any_alias "$doc_text" "轮次目标" "风险清单" "handoff 节奏说明" "scope frame" || return 1
        ok=1
        ;;
      design/gdd/elemental-tycoon.md)
        contains_any_alias "$doc_text" "设计章节补充" "系统依赖" "玩家路径说明" "GDD" || return 1
        ok=1
        ;;
      docs/elemental-tycoon-lua-unity-contract.md)
        contains_any_alias "$doc_text" "contract" "更新后的 contract" "统一契约" "契约" || return 1
        ok=1
        ;;
      Assets/GamePlay/Scripts/*)
        contains_any_alias "$doc_text" "最小 Lua 模块" "Config / Model / System / Register / View" "Lua 模块" || return 1
        ok=1
        ;;
      ET_BaseRoot|ET_BuildPads|ET_BattleGate|ET_HUDRoot)
        contains_any_alias "$doc_text" "场景对象" "脚本挂载" "组件配置" "回读结果" || return 1
        ok=1
        ;;
      "hud-and-world-space-ui-plan")
        contains_any_alias "$doc_text" "HUD 结构说明" "世界空间 UI 方案" "命名与数据映射" || return 1
        ok=1
        ;;
      "placeholder-art-plan")
        contains_any_alias "$doc_text" "占位资源命名方案" "反馈效果建议" "替换边界" || return 1
        ok=1
        ;;
      "elemental-tycoon.validation-report")
        contains_any_alias "$doc_text" "validation report" "deviations" "recommended actions" "root_cause" || return 1
        ok=1
        ;;
      "elemental-tycoon.qa-playtest-report")
        contains_any_alias "$doc_text" "playtest report" "回归矩阵" "top blockers" || return 1
        ok=1
        ;;
      "elemental-tycoon.reconciliation")
        contains_any_alias "$doc_text" "reconciliation decision" "follow-up tasks" "source_rules" || return 1
        ok=1
        ;;
      docs/coin-collection-lua-unity-contract.md)
        contains_any_alias "$doc_text" "契约文档" "更新后的契约文档" || return 1
        ok=1
        ;;
      Assets/GamePlay/TestCodex01/*)
        contains_any_alias "$doc_text" "脚手架文件" "System / Model / Register / View / Config" || return 1
        ok=1
        ;;
      CoinCollectionManagers|Coin_001)
        contains_any_alias "$doc_text" "场景对象" "组件挂载" "脚本路径绑定结果" || return 1
        ok=1
        ;;
      "CoinBillboard placeholder plan")
        contains_any_alias "$doc_text" "头顶 UI" "占位结构方案" "占位方案" || return 1
        ok=1
        ;;
      coin.phase1.validation-report)
        contains_any_alias "$doc_text" "checker 结果" "MCP 回读结果" "偏差清单" || return 1
        ok=1
        ;;
      "updated contract and next task pack")
        contains_any_alias "$doc_text" "更新后的契约和下一轮任务包" "下一轮任务包" || return 1
        ok=1
        ;;
      *)
        :
        ;;
    esac
  done <<< "$refs"
  [[ "$ok" -eq 1 ]]
}

extract_doc_tasks() {
  local doc_path=$1
  awk '
    /^## T[0-9]+/ {
      task_id = ""
      role = ""
      goal = ""
      inputs = ""
      must_produce = ""
      handoff = ""
      must_not_change = ""
      validation = ""
    }
    /\| `task_id` \| `/ {
      split($0, parts, "`")
      if (length(parts) >= 4) {
        task_id = parts[4]
      }
    }
    /\| `role` \| `/ {
      split($0, parts, "`")
      if (length(parts) >= 4) {
        role = parts[4]
      }
    }
    /\| `goal` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        goal = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", goal)
      }
    }
    /\| `inputs` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        inputs = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", inputs)
      }
    }
    /\| `must_produce` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        must_produce = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", must_produce)
      }
    }
    /\| `must_not_change` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        must_not_change = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", must_not_change)
      }
    }
    /\| `validation` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        validation = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", validation)
      }
    }
    /\| `handoff_to` \| / {
      n = split($0, parts, "`")
      handoff = ""
      for (i = 4; i <= n; i += 2) {
        if (parts[i] != "") {
          if (handoff != "") {
            handoff = handoff "," parts[i]
          } else {
            handoff = parts[i]
          }
        }
      }
      if (task_id != "" && role != "") {
        print task_id "\t" role "\t" goal "\t" inputs "\t" must_produce "\t" handoff "\t" must_not_change "\t" must_follow_rules "\t" validation "\t" validation_source_rules
      }
    }
    /\| `must_follow_rules` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        must_follow_rules = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", must_follow_rules)
      }
    }
    /\| `validation_source_rules` \| / {
      n = split($0, parts, "|")
      if (n >= 4) {
        validation_source_rules = parts[3]
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", validation_source_rules)
      }
    }
  ' "$doc_path"
}

extract_doc_success_definitions() {
  local doc_path=$1
  awk '
    /^## Success Definition/ {
      in_section = 1
      next
    }
    /^## / && in_section == 1 {
      in_section = 0
    }
    in_section == 1 && /^- / {
      sub(/^- /, "", $0)
      print $0
    }
  ' "$doc_path"
}

extract_rule_ids_from_text() {
  local text=$1
  printf '%s\n' "$text" | rg -o 'DVR-RULE-[A-Z]+-[0-9]+' | sort -u || true
}

main() {
  if [[ $# -ne 2 ]]; then
    usage
    exit 1
  fi

  local doc_path=$1
  local json_path=$2

  if [[ ! -f "$doc_path" ]]; then
    echo "Task pack doc not found: $doc_path" >&2
    exit 1
  fi

  if [[ ! -f "$json_path" ]]; then
    echo "Task pack json not found: $json_path" >&2
    exit 1
  fi

  require_jq

  TMP_DIR=$(mktemp -d)
  trap 'rm -rf "$TMP_DIR"' EXIT

  extract_doc_tasks "$doc_path" > "$TMP_DIR/doc_tasks.tsv"
  extract_doc_success_definitions "$doc_path" > "$TMP_DIR/doc_success.txt"
  jq -r '.tasks[] | [.task_id, .role, .goal, (.inputs | map(.ref) | join("；")), (.must_produce | map(.ref) | join("；")), (.handoff_to | join(",")), (.must_not_change | join("；")), ((.must_follow_rules // []) | join("；")), (.validation | map(.rule) | join("；")), (.validation | map((.source_rules // []) | join("；")) | join("；"))] | @tsv' "$json_path" > "$TMP_DIR/json_tasks.tsv"
  jq -r '.success_definition[]' "$json_path" > "$TMP_DIR/json_success.txt"

  local doc_task_count json_task_count doc_success_count json_success_count
  doc_task_count=$(wc -l < "$TMP_DIR/doc_tasks.tsv" | tr -d ' ')
  json_task_count=$(wc -l < "$TMP_DIR/json_tasks.tsv" | tr -d ' ')
  doc_success_count=$(wc -l < "$TMP_DIR/doc_success.txt" | tr -d ' ')
  json_success_count=$(wc -l < "$TMP_DIR/json_success.txt" | tr -d ' ')

  echo "Checking alignment:"
  echo "  doc:  $doc_path"
  echo "  json: $json_path"

  if [[ "$doc_task_count" -eq "$json_task_count" ]]; then
    pass "task count matches ($doc_task_count)"
  else
    fail "task count differs (doc=$doc_task_count, json=$json_task_count)"
  fi

  local missing_in_json=0
  local missing_in_doc=0
  local role_mismatch=0

  while IFS=$'\t' read -r task_id role goal inputs must_produce handoff must_not_change must_follow_rules validation validation_source_rules; do
    [[ -z "$task_id" ]] && continue
    if jq -e --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id)' "$json_path" >/dev/null; then
      :
    else
      fail "task_id missing in json: $task_id"
      missing_in_json=$((missing_in_json + 1))
      continue
    fi

    local json_role
    json_role=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .role' "$json_path")
    if [[ "$role" == "$json_role" ]]; then
      pass "role aligned for $task_id ($role)"
    else
      fail "role mismatch for $task_id (doc=$role, json=$json_role)"
      role_mismatch=$((role_mismatch + 1))
    fi

    local json_goal
    json_goal=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .goal' "$json_path")
    if [[ "$goal" == "$json_goal" ]]; then
      pass "goal aligned for $task_id"
    else
      fail "goal mismatch for $task_id"
    fi

    if check_input_coverage "$inputs" "$task_id" "$json_path"; then
      pass "inputs coverage aligned for $task_id"
    else
      fail "inputs coverage mismatch for $task_id (doc=$inputs)"
    fi

    if check_output_coverage "$must_produce" "$task_id" "$json_path"; then
      pass "must_produce coverage aligned for $task_id"
    else
      fail "must_produce coverage mismatch for $task_id (doc=$must_produce)"
    fi

    local json_handoff normalized_doc_handoff normalized_json_handoff
    json_handoff=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | (.handoff_to | join(","))' "$json_path")
    normalized_doc_handoff=$(printf '%s\n' "$handoff" | tr ',' '\n' | sed '/^$/d' | sort | paste -sd, -)
    normalized_json_handoff=$(printf '%s\n' "$json_handoff" | tr ',' '\n' | sed '/^$/d' | sort | paste -sd, -)
    if [[ "$normalized_doc_handoff" == "$normalized_json_handoff" ]]; then
      pass "handoff aligned for $task_id"
    else
      fail "handoff mismatch for $task_id (doc=$handoff, json=$json_handoff)"
    fi

    local json_must_not_change normalized_doc_must_not_change normalized_json_must_not_change
    json_must_not_change=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | (.must_not_change | join("；"))' "$json_path")
    normalized_doc_must_not_change=$(normalize_list_items "$must_not_change")
    normalized_json_must_not_change=$(normalize_list_items "$json_must_not_change")
    if [[ "$normalized_doc_must_not_change" == "$normalized_json_must_not_change" ]]; then
      pass "must_not_change aligned for $task_id"
    else
      fail "must_not_change mismatch for $task_id (doc=$must_not_change, json=$json_must_not_change)"
    fi

    local json_validation
    json_validation=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | (.validation | map(.rule) | join("；"))' "$json_path")
    local normalized_doc_validation normalized_json_validation
    normalized_doc_validation=$(normalize_validation_text "$validation")
    normalized_json_validation=$(normalize_validation_text "$json_validation")
    if [[ "$normalized_doc_validation" == "$normalized_json_validation" ]]; then
      pass "validation aligned for $task_id"
    else
      fail "validation mismatch for $task_id (doc=$validation, json=$json_validation)"
    fi

    local doc_task_rule_ids doc_validation_rule_ids json_task_rule_ids json_validation_rule_ids
    doc_task_rule_ids=$(extract_rule_ids_from_text "$must_follow_rules")
    doc_validation_rule_ids=$(extract_rule_ids_from_text "$validation_source_rules")
    json_task_rule_ids=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .must_follow_rules[]?' "$json_path" | sort -u)
    json_validation_rule_ids=$(jq -r --arg task_id "$task_id" '.tasks[] | select(.task_id == $task_id) | .validation[].source_rules[]?' "$json_path" | sort -u)

    if [[ -n "$doc_task_rule_ids" || -n "$json_task_rule_ids" ]]; then
      diff -u <(printf '%s\n' "$doc_task_rule_ids") <(printf '%s\n' "$json_task_rule_ids") >/dev/null \
        && pass "must_follow_rules aligned for $task_id" \
        || warn "must_follow_rules mismatch for $task_id"
    fi

    if [[ -n "$doc_validation_rule_ids" || -n "$json_validation_rule_ids" ]]; then
      diff -u <(printf '%s\n' "$doc_validation_rule_ids") <(printf '%s\n' "$json_validation_rule_ids") >/dev/null \
        && pass "validation source_rules aligned for $task_id" \
        || warn "validation source_rules mismatch for $task_id"
    fi
  done < "$TMP_DIR/doc_tasks.tsv"

  while IFS=$'\t' read -r task_id role goal inputs must_produce handoff must_not_change must_follow_rules validation validation_source_rules; do
    [[ -z "$task_id" ]] && continue
    if rg -Fq "$task_id" "$TMP_DIR/doc_tasks.tsv"; then
      :
    else
      fail "task_id missing in doc: $task_id"
      missing_in_doc=$((missing_in_doc + 1))
    fi
  done < "$TMP_DIR/json_tasks.tsv"

  if [[ "$missing_in_json" -eq 0 && "$missing_in_doc" -eq 0 ]]; then
    pass "task_id coverage aligned"
  fi

  if [[ "$doc_success_count" -eq "$json_success_count" ]]; then
    pass "success definition count matches ($doc_success_count)"
  else
    fail "success definition count differs (doc=$doc_success_count, json=$json_success_count)"
  fi

  while IFS= read -r line; do
    [[ -z "$line" ]] && continue
    if rg -Fqx "$line" "$TMP_DIR/json_success.txt"; then
      pass "success definition aligned: $line"
    else
      fail "success definition missing in json: $line"
    fi
  done < "$TMP_DIR/doc_success.txt"

  echo
  echo "Summary:"
  echo "  PASS: $PASS_COUNT"
  echo "  WARN: $WARN_COUNT"
  echo "  FAIL: $FAIL_COUNT"

  if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
  fi
}

main "$@"
