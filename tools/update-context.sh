#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
CONTEXT_PATH="$ROOT_DIR/context.md"
TMP_DIR=$(mktemp -d)
TMP_BLOCK="$TMP_DIR/context-block.md"
TMP_OUT="$TMP_DIR/context.md"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

if [[ ! -f "$CONTEXT_PATH" ]]; then
  echo "Missing context file: $CONTEXT_PATH" >&2
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is required to update context.md" >&2
  exit 1
fi

latest_round_dir() {
  local feature=$1
  local base_dir="$ROOT_DIR/output/agent-runs/$feature"
  if [[ ! -d "$base_dir" ]]; then
    return 1
  fi

  find "$base_dir" -mindepth 1 -maxdepth 1 -type d -name 'round-*' | sort -V | tail -n 1
}

append_feature_snapshot() {
  local feature=$1
  local round_dir
  round_dir=$(latest_round_dir "$feature" || true)

  if [[ -z "${round_dir:-}" ]]; then
    echo "- \`$feature\`: no runtime rounds found" >> "$TMP_BLOCK"
    return
  fi

  local round_name status_path run_log_path round_name_only runtime_status next_action
  round_name=$(basename "$round_dir")
  status_path="$round_dir/status.json"
  run_log_path="$round_dir/run-log.md"
  round_name_only="$round_name"

  if [[ -f "$status_path" ]]; then
    runtime_status=$(jq -r '.status // "unknown"' "$status_path")
    next_action=$(jq -r '.next_action // "n/a"' "$status_path")
    echo "- \`$feature\`: latest round \`$round_name_only\`, status \`$runtime_status\`, next action: $next_action" >> "$TMP_BLOCK"
  else
    echo "- \`$feature\`: latest round \`$round_name_only\`, but status.json is missing" >> "$TMP_BLOCK"
  fi

  if [[ -f "$run_log_path" ]]; then
    echo "  source: \`output/agent-runs/$feature/$round_name_only/run-log.md\`" >> "$TMP_BLOCK"
  fi
}

BRANCH=$(git -C "$ROOT_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
LATEST_COMMIT=$(git -C "$ROOT_DIR" log -1 --oneline 2>/dev/null || echo "no commits")
GENERATED_AT=$(date '+%Y-%m-%d %H:%M:%S %Z')
SESSION_STATE_PATH="$ROOT_DIR/production/session-state/active.md"

{
  echo "- Last auto-refresh: \`$GENERATED_AT\`"
  echo "- Current branch: \`$BRANCH\`"
  echo "- Latest commit: \`$LATEST_COMMIT\`"
  if [[ -f "$SESSION_STATE_PATH" ]]; then
    echo "- Active session state: present at \`production/session-state/active.md\`"
  else
    echo "- Active session state: not present"
  fi

  local_changes=$(git -C "$ROOT_DIR" status --short 2>/dev/null | wc -l | tr -d ' ')
  echo "- Working tree entries: \`$local_changes\`"
  echo "- Runtime summary:"
} > "$TMP_BLOCK"

append_feature_snapshot "elemental-tycoon"
append_feature_snapshot "coin-collection"

python3 - "$CONTEXT_PATH" "$TMP_BLOCK" "$TMP_OUT" <<'PY'
from pathlib import Path
import sys

context_path = Path(sys.argv[1])
block_path = Path(sys.argv[2])
out_path = Path(sys.argv[3])

start_marker = "<!-- AUTO-GENERATED:START -->"
end_marker = "<!-- AUTO-GENERATED:END -->"

context = context_path.read_text()
block = block_path.read_text().rstrip()

start = context.find(start_marker)
end = context.find(end_marker)
if start == -1 or end == -1 or end < start:
    raise SystemExit("Could not find auto-generated markers in context.md")

start_content = start + len(start_marker)
updated = context[:start_content] + "\n" + block + "\n" + context[end:]
out_path.write_text(updated)
PY

mv "$TMP_OUT" "$CONTEXT_PATH"
echo "Updated $CONTEXT_PATH"
