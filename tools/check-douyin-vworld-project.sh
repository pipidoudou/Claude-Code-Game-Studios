#!/usr/bin/env bash
set -u

MODE="auto"
TARGET_DIR="."

while [ $# -gt 0 ]; do
  case "$1" in
    --mode)
      MODE="${2:-auto}"
      shift 2
      ;;
    --mode=*)
      MODE="${1#*=}"
      shift
      ;;
    *)
      TARGET_DIR="$1"
      shift
      ;;
  esac
done

TARGET_DIR="${TARGET_DIR%/}"

PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0
SUGGESTIONS=""
STANDALONE_PROJECT=0

print_header() {
  echo "=== Douyin VWorld Project Check ==="
  echo "Target: $TARGET_DIR"
  echo
}

pass() {
  PASS_COUNT=$((PASS_COUNT + 1))
  echo "[PASS] $1"
}

warn() {
  WARN_COUNT=$((WARN_COUNT + 1))
  echo "[WARN] $1"
}

fail() {
  FAIL_COUNT=$((FAIL_COUNT + 1))
  echo "[FAIL] $1"
}

rule_label() {
  local rule_id="$1"
  if [ -n "${rule_id:-}" ]; then
    printf '[%s] ' "$rule_id"
  fi
}

add_suggestion() {
  local text="$1"
  case "$SUGGESTIONS" in
    *"$text"*) ;;
    *)
      if [ -n "$SUGGESTIONS" ]; then
        SUGGESTIONS="${SUGGESTIONS}
- $text"
      else
        SUGGESTIONS="- $text"
      fi
      ;;
  esac
}

has_path() {
  [ -e "$TARGET_DIR/$1" ]
}

has_file() {
  [ -f "$TARGET_DIR/$1" ]
}

has_dir() {
  [ -d "$TARGET_DIR/$1" ]
}

check_required_path() {
  local path="$1"
  local label="$2"
  if has_path "$path"; then
    pass "$label present: $path"
  else
    fail "$label missing: $path"
  fi
}

check_required_file() {
  local path="$1"
  local label="$2"
  if has_file "$path"; then
    pass "$label present: $path"
  else
    fail "$label missing: $path"
  fi
}

check_required_dir() {
  local path="$1"
  local label="$2"
  if has_dir "$path"; then
    pass "$label present: $path"
  else
    fail "$label missing: $path"
  fi
}

detect_mode() {
  if [ "$MODE" != "auto" ]; then
    return
  fi

  if has_dir "Assets" || has_dir "ProjectSettings"; then
    MODE="project"
    return
  fi

  if has_dir ".claude" && has_dir "docs" && has_file "docs/douyin-vworld-codegen-playbook.md"; then
    MODE="system"
    return
  fi

  MODE="project"
}

detect_project_profile() {
  if [ "$MODE" != "project" ]; then
    return
  fi

  if ! has_file "CLAUDE.md" && ! has_file ".claude/settings.json"; then
    STANDALONE_PROJECT=1
  fi
}

check_project_version() {
  local path="ProjectSettings/ProjectVersion.txt"
  if ! has_file "$path"; then
    fail "Unity version file missing: $path"
    add_suggestion "创建 ProjectSettings/ProjectVersion.txt，并固定 Unity 版本为 2021.3.14f1。"
    return
  fi

  if grep -q "2021.3.14f1" "$TARGET_DIR/$path" 2>/dev/null; then
    pass "Unity version pinned to 2021.3.14f1"
  else
    warn "Unity version file exists but is not 2021.3.14f1"
    add_suggestion "把 ProjectVersion.txt 调整到 2021.3.14f1，和平台约束保持一致。"
  fi
}

check_index_lua_location() {
  local correct_path="Assets/GamePlay/index.lua"

  if has_file "$correct_path"; then
    pass "Lua entry found at required path: $correct_path"
  else
    fail "Lua entry missing at required path: $correct_path"
    add_suggestion "创建 Assets/GamePlay/index.lua，作为抖音虚拟世界项目固定入口。"
  fi

  if has_dir "Assets/GamePlay"; then
    local stray
    stray=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "index.lua" 2>/dev/null \
      | grep -v "/Assets/GamePlay/index.lua$" \
      | grep -v "/Assets/GamePlay/DouyinGameplayLuaFramework/" \
      | head -1 || true)
    if [ -n "$stray" ]; then
      warn "Additional index.lua found outside required root path: ${stray#$TARGET_DIR/}"
    fi
  fi
}

check_sdk_and_framework() {
  if has_dir "Assets/DouyinVCreateSDK"; then
    pass "SDK directory present: Assets/DouyinVCreateSDK"
  else
    fail "SDK directory missing: Assets/DouyinVCreateSDK"
    add_suggestion "把 DouyinVCreateSDK 放到 Assets/DouyinVCreateSDK/。"
  fi

  if has_dir "Assets/GamePlay/DouyinGameplayLuaFramework"; then
    pass "Gameplay framework directory present: Assets/GamePlay/DouyinGameplayLuaFramework"
  else
    fail "Gameplay framework directory missing: Assets/GamePlay/DouyinGameplayLuaFramework"
    add_suggestion "把 DouyinGameplayLuaFramework 放到 Assets/GamePlay/DouyinGameplayLuaFramework/。"
  fi
}

check_custom_gameplay_root() {
  if ! has_dir "Assets/GamePlay"; then
    fail "Gameplay root missing: Assets/GamePlay"
    add_suggestion "创建 Assets/GamePlay/ 根目录，并在其中放置入口、官方框架和自定义模块。"
    return
  fi

  local custom_dirs
  custom_dirs=$(find "$TARGET_DIR/Assets/GamePlay" -mindepth 1 -maxdepth 1 -type d \
    ! -name "DouyinGameplayLuaFramework" \
    ! -name ".svn" \
    ! -name ".git" 2>/dev/null || true)

  if [ -z "$custom_dirs" ]; then
    warn "No custom game module found under Assets/GamePlay/"
    add_suggestion "在 Assets/GamePlay/ 下创建你的游戏模块目录，例如 Assets/GamePlay/YourGame/。"
    return
  fi

  if echo "$custom_dirs" | grep -qx "$TARGET_DIR/Assets/GamePlay/Scripts"; then
    pass "Flat gameplay layout detected: Assets/GamePlay/Scripts"

    for subdir in System Systems Model UI Views Config Service Prefabs Material Materials Effects; do
      if [ -d "$TARGET_DIR/Assets/GamePlay/$subdir" ]; then
        pass "Gameplay directory present: Assets/GamePlay/$subdir"
      elif [ -d "$TARGET_DIR/Assets/GamePlay/Scripts/$subdir" ]; then
        pass "Gameplay directory present: Assets/GamePlay/Scripts/$subdir"
      fi
    done

    if [ -d "$TARGET_DIR/Assets/GamePlay/Scripts/System" ] || [ -d "$TARGET_DIR/Assets/GamePlay/Scripts/Systems" ]; then
      pass "Gameplay system directory detected in flat layout"
    else
      warn "Flat gameplay layout is missing System/Systems directory under Assets/GamePlay/Scripts"
      add_suggestion "在 Assets/GamePlay/Scripts/ 下补齐 System 或 Systems 目录。"
    fi
    return
  fi

  local first_dir
  first_dir=$(echo "$custom_dirs" | head -1)
  local module_name
  module_name=$(basename "$first_dir")
  pass "Custom game module detected: Assets/GamePlay/$module_name"

  for subdir in Systems Model Views Config Prefabs Materials Effects; do
    if [ -d "$first_dir/$subdir" ]; then
      pass "Module subdirectory present: Assets/GamePlay/$module_name/$subdir"
    else
      warn "Module subdirectory missing: Assets/GamePlay/$module_name/$subdir"
      add_suggestion "补齐模块子目录 Assets/GamePlay/$module_name/$subdir ."
    fi
  done
}

check_docs_baseline() {
  check_required_file "docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md" "Platform constraints doc"
  check_required_file "docs/douyin-vworld-reference/VERSION.md" "Version reference doc"

  if has_file "design/gdd/game-concept.md"; then
    pass "Game concept doc present: design/gdd/game-concept.md"
  else
    warn "Game concept doc missing: design/gdd/game-concept.md"
    add_suggestion "补一个 design/gdd/game-concept.md，或先用 Codex 走一次 concept/system 设计流程。"
  fi
}

check_production_dirs() {
  for path in production/session-state production/session-logs production/tasks production/sprints; do
    if has_dir "$path"; then
      pass "Production directory present: $path"
    else
      warn "Production directory missing: $path"
      add_suggestion "补齐生产管理目录：${path}。"
    fi
  done
}

check_system_repo_assets() {
  check_required_file "README.md" "Repository README"
  check_required_file "CLAUDE.md" "Repository guidance"
  check_required_dir ".claude" "Workflow assets"
  check_required_dir ".claude/agents" "Agent definitions"
  check_required_dir ".claude/skills" "Workflow specs"
  check_required_dir ".claude/docs" "Internal docs"
  check_required_file "docs/douyin-vworld-codegen-playbook.md" "Douyin codegen playbook"
  check_required_file "docs/codex-workflow-entrypoints.md" "Codex workflow entrypoints"
  check_required_file "docs/douyin-vworld-project-scaffold-spec.md" "Project scaffold spec"
  check_required_file "docs/unity-configuration-standard.md" "Unity configuration standard"
  check_required_file ".claude/docs/templates/lua-module-template.md" "Lua module template"

  if has_dir "tools"; then
    pass "Tools directory present: tools"
  else
    warn "Tools directory missing: tools"
  fi
}

run_project_checks() {
  if [ "$STANDALONE_PROJECT" -eq 1 ]; then
    warn "Standalone Unity project detected: repository guidance files are not required"
  else
    check_required_file "CLAUDE.md" "Repository guidance"
    check_required_file ".claude/settings.json" "AI settings"
  fi
  check_required_dir "Assets" "Unity Assets root"
  check_required_dir "ProjectSettings" "Unity ProjectSettings root"

  check_project_version
  check_index_lua_location
  check_index_lua_content
  check_sdk_and_framework
  check_custom_gameplay_root
  if [ "$STANDALONE_PROJECT" -eq 1 ]; then
    warn "Skipping repository-doc baseline checks for standalone Unity project"
    warn "Skipping production directory checks for standalone Unity project"
  else
    check_docs_baseline
    check_production_dirs
  fi
  check_readonly_zone_writes
  check_lua_code_presence
  check_register_lua_conventions
  check_base_class_init_conventions
  check_ioc_null_guards
  check_listener_cleanup
  check_evtmsgsystem_teardown
  check_onnetspawned_network_guards
  check_unity_lifecycle_network_guards
  check_varsync_usage_guards
  check_interaction_view_debug_logs
  check_scene_configuration
}

run_system_repo_checks() {
  check_system_repo_assets
  check_codegen_guardrails
  check_feature_contract_guardrails
  check_runtime_debug_artifact_guardrails

  if has_dir "Assets" || has_dir "ProjectSettings"; then
    warn "System repo also contains Unity project directories; consider running --mode project for full project validation"
  else
    pass "System repo mode confirmed: Unity project scaffold is not required at repository root"
  fi
}

check_readonly_zone_writes() {
  local sdk_lua framework_lua
  sdk_lua=$(find "$TARGET_DIR/Assets/DouyinVCreateSDK" -type f -name "*.lua" 2>/dev/null | wc -l | tr -d ' ' || true)
  framework_lua=$(find "$TARGET_DIR/Assets/GamePlay/DouyinGameplayLuaFramework" -type f -name "*.lua" 2>/dev/null | wc -l | tr -d ' ' || true)

  if has_dir "Assets/DouyinVCreateSDK"; then
    pass "SDK directory exists for manual read-only review"
    [ "${sdk_lua:-0}" -gt 0 ] && warn "SDK directory contains Lua files; ensure project logic is not being added there"
  fi

  if has_dir "Assets/GamePlay/DouyinGameplayLuaFramework"; then
    pass "Framework directory exists for manual read-only review"
    [ "${framework_lua:-0}" -gt 0 ] && pass "Framework Lua files detected"
  fi

  check_framework_asset_presence
}

check_lua_code_presence() {
  if ! has_dir "Assets/GamePlay"; then
    fail "Cannot inspect Lua files because Assets/GamePlay is missing"
    add_suggestion "先补齐 Assets/GamePlay/ 目录，再添加 Lua 系统骨架。"
    return
  fi

  local lua_count
  lua_count=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" 2>/dev/null | wc -l | tr -d ' ')

  if [ "${lua_count:-0}" -gt 0 ]; then
    pass "Lua gameplay files detected: $lua_count"
  else
    warn "No Lua gameplay files found under Assets/GamePlay"
    add_suggestion "在自定义模块下创建最小 Lua 骨架，例如 System、SystemRegister、Model、View。"
  fi
}

check_index_lua_content() {
  local index_path="Assets/GamePlay/index.lua"

  if ! has_file "$index_path"; then
    return
  fi

  if rg -q 'require[[:space:]]+"DouyinGameplayLuaFramework\.Scripts\.index"' "$TARGET_DIR/$index_path"; then
    pass "$(rule_label "DVR-RULE-ENTRY-001")index.lua loads DouyinGameplayLuaFramework entry"
  else
    fail "$(rule_label "DVR-RULE-ENTRY-001")index.lua does not load DouyinGameplayLuaFramework.Scripts.index"
    add_suggestion "在 Assets/GamePlay/index.lua 中先 require \"DouyinGameplayLuaFramework.Scripts.index\"。"
  fi

  if rg -q 'require[[:space:]]+".*Register(\.lua)?"' "$TARGET_DIR/$index_path"; then
    warn "$(rule_label "DVR-RULE-ENTRY-002")index.lua appears to require Register scripts"
    add_suggestion "不要在 Assets/GamePlay/index.lua 中 require XxxRegister.lua；只加载类定义，把注册留给场景内挂载脚本。"
  else
    pass "$(rule_label "DVR-RULE-ENTRY-002")index.lua does not directly require Register scripts"
  fi

  if rg -q 'require[[:space:]]+".*IOCContainer|_G\.GetSys|_G\.GetMol|rawset\([[:space:]]*_G[[:space:]]*,[[:space:]]*"GetSys"|rawset\([[:space:]]*_G[[:space:]]*,[[:space:]]*"GetMol"' "$TARGET_DIR/$index_path"; then
    warn "$(rule_label "DVR-RULE-ENTRY-001")index.lua appears to contain custom IOC/bootstrap logic"
    add_suggestion "优先保持 Assets/GamePlay/index.lua 为官方最小入口：require \"DouyinGameplayLuaFramework.Scripts.index\"。若 GetSys/GetMol 异常，先排查框架初始化链，而不是在 index.lua 里补自定义 bootstrap。"
  else
    pass "$(rule_label "DVR-RULE-ENTRY-001")index.lua does not contain obvious custom IOC/bootstrap patches"
  fi
}

check_register_lua_conventions() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local register_files
  register_files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*Register.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$register_files" ]; then
    return
  fi

  local found_issue=0
  while IFS= read -r file; do
    [ -n "$file" ] || continue
    local relative_path
    relative_path=${file#$TARGET_DIR/}

    if rg -n 'function[[:space:]]+[A-Za-z0-9_]+:(Awake|Start|Update|OnDestroy)[[:space:]]*\(' "$file" >/dev/null 2>&1; then
      warn "$(rule_label "DVR-RULE-LIFECYCLE-001")Register lifecycle uses class-method syntax: $relative_path"
      add_suggestion "把 ${relative_path} 中的生命周期函数改成全局函数，例如 function Awake() / function Start() / function Update() / function OnDestroy()。"
      found_issue=1
    fi

    if rg -n 'IOCContainer:Register(System)?\(' "$file" >/dev/null 2>&1; then
      if rg -n '^[[:space:]]*function[[:space:]]+Awake[[:space:]]*\(' "$file" >/dev/null 2>&1; then
        pass "Register script defines global Awake: $relative_path"
      else
        warn "$(rule_label "DVR-RULE-LIFECYCLE-001")Register script appears to register system without global Awake: $relative_path"
        add_suggestion "在 ${relative_path} 中使用全局 Awake() 执行 IOCContainer 注册。"
        found_issue=1
      fi

      if rg -n '^[[:space:]]*function[[:space:]]+OnDestroy[[:space:]]*\(' "$file" >/dev/null 2>&1; then
        pass "Register script defines global OnDestroy: $relative_path"
      else
        warn "$(rule_label "DVR-RULE-LIFECYCLE-001")Register script appears to register system without global OnDestroy: $relative_path"
        add_suggestion "在 ${relative_path} 中补全全局 OnDestroy()，移除系统注册并清理资源。"
        found_issue=1
      fi

      if rg -n '^[[:space:]]*function[[:space:]]+Update[[:space:]]*\(' "$file" >/dev/null 2>&1; then
        pass "$(rule_label "DVR-RULE-REGISTER-001")Register script defines global Update: $relative_path"
      else
        warn "$(rule_label "DVR-RULE-REGISTER-001")Register script appears to register system without global Update: $relative_path"
        add_suggestion "在 ${relative_path} 中补全全局 Update()，保持 Register 生命周期壳完整。"
        found_issue=1
      fi
    fi
  done <<EOF
$register_files
EOF

  if [ "$found_issue" -eq 0 ]; then
    pass "Register Lua convention check found no obvious lifecycle-shape issues"
  fi
}

check_base_class_init_conventions() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local found_issue=0
  while IFS= read -r file; do
    [ -n "$file" ] || continue
    local relative_path
    relative_path=${file#$TARGET_DIR/}

    if rg -q 'BaseClass:DefineClass\("[^"]+",[[:space:]]*BaseSystem\)' "$file"; then
      if rg -q 'function[[:space:]]+[A-Za-z_][A-Za-z0-9_]*:__init[[:space:]]*\(' "$file"; then
        if rg -q 'BaseSystem\.__init[[:space:]]*\([[:space:]]*self[[:space:]]*\)' "$file"; then
          pass "BaseSystem subclass init looks correct: $relative_path"
        else
          warn "BaseSystem subclass defines __init without visible BaseSystem.__init(self): $relative_path"
          add_suggestion "Check ${relative_path}: if this class inherits BaseSystem and defines __init(), call BaseSystem.__init(self) explicitly."
          found_issue=1
        fi
      fi
    fi

    if rg -q 'BaseClass:DefineClass\("[^"]+",[[:space:]]*BaseModelData\)' "$file"; then
      if rg -q 'function[[:space:]]+[A-Za-z_][A-Za-z0-9_]*:__init[[:space:]]*\(' "$file"; then
        if rg -q 'BaseModelData\.__init[[:space:]]*\([[:space:]]*self[[:space:]]*,' "$file" || \
           rg -q 'BaseModelData\.__init[[:space:]]*\([[:space:]]*self[[:space:]]*\)' "$file"; then
          pass "BaseModelData subclass init looks correct: $relative_path"
        else
          warn "BaseModelData subclass defines __init without visible BaseModelData.__init(...): $relative_path"
          add_suggestion "Check ${relative_path}: if this class inherits BaseModelData and defines __init(), call BaseModelData.__init(self, ...) explicitly."
          found_issue=1
        fi
      fi
    fi
  done <<EOF
$files
EOF

  if [ "$found_issue" -eq 0 ]; then
    pass "Base class init convention check found no obvious missing BaseSystem/BaseModelData init calls"
  fi
}

check_ioc_null_guards() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local results
  results=$(
    while IFS= read -r file; do
      [ -n "$file" ] || continue

      while IFS= read -r match_line; do
        [ -n "$match_line" ] || continue

        local line_no line_text var_name window
        line_no=${match_line%%:*}
        line_text=${match_line#*:}
        var_name=$(printf "%s\n" "$line_text" | sed -E 's/^[[:space:]]*local[[:space:]]+([A-Za-z_][A-Za-z0-9_]*)[[:space:]]*=.*/\1/')

        if [ -z "${var_name:-}" ]; then
          continue
        fi

        window=$(sed -n "$((line_no + 1)),$((line_no + 4))p" "$file")

        if printf "%s\n" "$window" | rg -q "if[[:space:]]+not[[:space:]]+${var_name}|if[[:space:]]+${var_name}[[:space:]]+then|if[[:space:]]+${var_name}[[:space:]]*~=[[:space:]]*nil|if[[:space:]]+${var_name}[[:space:]]*==[[:space:]]*nil|and[[:space:]]+${var_name}[[:space:]]*then"; then
          continue
        fi

        local risky_call
        risky_call=$(printf "%s\n" "$window" | rg -n "${var_name}:[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\\(" | head -1 || true)
        if [ -n "$risky_call" ]; then
          local relative_offset risky_line
          relative_offset=${risky_call%%:*}
          risky_line=$((line_no + relative_offset))
          printf "%s:%d:%d:%s\n" "$file" "$line_no" "$risky_line" "$var_name"
        fi
      done <<EOF_MATCH
$(rg -n '^[[:space:]]*local[[:space:]]+[A-Za-z_][A-Za-z0-9_]*[[:space:]]*=[[:space:]]*(GetSys|GetMol|GetMod)[[:space:]]*\(' "$file" || true)
EOF_MATCH
    done <<EOF
$files
EOF
  )

  if [ -z "$results" ]; then
    pass "IOC access check found no obvious unguarded GetSys/GetMol/GetMod use"
    return
  fi

  warn "$(rule_label "DVR-RULE-IOC-001")IOC access check found GetSys/GetMol/GetMod results used without obvious nearby nil guard"
  while IFS= read -r result; do
    [ -n "$result" ] || continue
    local file_path assign_line call_line var_name relative_path remainder
    file_path=${result%%:*}
    remainder=${result#*:}
    assign_line=${remainder%%:*}
    remainder=${remainder#*:}
    call_line=${remainder%%:*}
    var_name=${remainder#*:}
    relative_path=${file_path#$TARGET_DIR/}
    warn "$(rule_label "DVR-RULE-IOC-001")Potential IOC nil-guard risk: ${relative_path}:${call_line} uses ${var_name} without obvious guard after assignment at line ${assign_line}"
    add_suggestion "检查 ${relative_path}:${assign_line}-${call_line}，给 ${var_name} 增加 if ${var_name} then / if not ${var_name} then return end 这类判空保护。"
  done <<EOF
$results
EOF
}

check_listener_cleanup() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local found_issue=0
  while IFS= read -r file; do
    [ -n "$file" ] || continue
    local relative_path
    relative_path=${file#$TARGET_DIR/}

    if ! rg -n '(:AddListener\(|:On\(|:Once\()' "$file" >/dev/null 2>&1; then
      continue
    fi

    local has_cleanup has_ondestroy
    has_cleanup=0
    has_ondestroy=0

    if rg -n '(:RemoveListener\(|:Off\()' "$file" >/dev/null 2>&1; then
      has_cleanup=1
    fi

    if rg -n '^[[:space:]]*function[[:space:]]+OnDestroy[[:space:]]*\(' "$file" >/dev/null 2>&1 || \
       rg -n '^[[:space:]]*function[[:space:]]+[A-Za-z0-9_]+:OnDestroy[[:space:]]*\(' "$file" >/dev/null 2>&1; then
      has_ondestroy=1
    fi

    if [ "$has_cleanup" -eq 0 ]; then
      warn "Listener cleanup check found subscriptions without visible RemoveListener/Off: $relative_path"
      add_suggestion "检查 ${relative_path} 的监听注册逻辑，并在 OnDestroy() 中补 RemoveListener / Off 清理。"
      found_issue=1
      continue
    fi

    if [ "$has_ondestroy" -eq 0 ]; then
      warn "Listener cleanup check found listener cleanup but no visible OnDestroy: $relative_path"
      add_suggestion "检查 ${relative_path} 是否应把监听清理统一收敛到 OnDestroy()。"
      found_issue=1
    fi
  done <<EOF
$files
EOF

  if [ "$found_issue" -eq 0 ]; then
    pass "Listener cleanup check found no obvious missing teardown patterns"
  fi
}

check_evtmsgsystem_teardown() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local found_issue=0
  while IFS= read -r file; do
    [ -n "$file" ] || continue
    local relative_path
    relative_path=${file#$TARGET_DIR/}

    if ! rg -q 'evtMsgSystem:On\(|GetSys\("EvtMsgSystem"\)' "$file"; then
      continue
    fi

    if ! rg -q 'evtMsgSystem:On\(' "$file"; then
      continue
    fi

    if ! rg -q 'function[[:space:]]+OnDestroy[[:space:]]*\(' "$file" && \
       ! rg -q 'function[[:space:]]+[A-Za-z0-9_]+:OnDestroy[[:space:]]*\(' "$file"; then
      warn "$(rule_label "DVR-RULE-EVENT-002")EvtMsgSystem check found subscriptions but no visible OnDestroy: $relative_path"
      add_suggestion "检查 ${relative_path} 中 evtMsgSystem 订阅逻辑，建议在 OnDestroy() 中执行 Off 清理。"
      found_issue=1
      continue
    fi

    if ! rg -q 'evtMsgSystem:Off\(' "$file"; then
      warn "$(rule_label "DVR-RULE-EVENT-002")EvtMsgSystem check found subscriptions but no visible evtMsgSystem:Off(...): $relative_path"
      add_suggestion "检查 ${relative_path} 中 evtMsgSystem 订阅逻辑，建议在 OnDestroy() 中显式调用 evtMsgSystem:Off(...)。"
      found_issue=1
    fi

    if rg -q 'evtMsgSystem:On\([^)]*,[[:space:]]*function[[:space:]]*\([[:space:]]*[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\)' "$file"; then
      warn "$(rule_label "DVR-RULE-EVENT-001")EvtMsgSystem listener may be using single-argument callback signature: $relative_path"
      add_suggestion "检查 ${relative_path} 中 evtMsgSystem:On(...) 的 listener 是否应改为 function(eventName, data) 或 function(eventName, ...)。"
      found_issue=1
    fi

    if rg -q 'evtMsgSystem:Off\([[:space:]]*[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\)' "$file"; then
      warn "$(rule_label "DVR-RULE-EVENT-002")EvtMsgSystem Off(...) may be missing explicit eventName: $relative_path"
      add_suggestion "检查 ${relative_path} 中 evtMsgSystem:Off(...) 是否显式传入 eventName 和 listener，例如 evtMsgSystem:Off(\"CoinChanged\", listener)。"
      found_issue=1
    fi
  done <<EOF
$files
EOF

  if [ "$found_issue" -eq 0 ]; then
    pass "EvtMsgSystem teardown check found no obvious missing Off/OnDestroy patterns"
  fi
}

check_framework_asset_presence() {
  if ! has_dir "Assets/GamePlay/DouyinGameplayLuaFramework"; then
    return
  fi

  local framework_file_count
  framework_file_count=$(find "$TARGET_DIR/Assets/GamePlay/DouyinGameplayLuaFramework" -type f 2>/dev/null | wc -l | tr -d ' ')

  if [ "${framework_file_count:-0}" -eq 0 ]; then
    warn "Framework directory is present but appears empty; scene-level framework checks deferred until real framework assets are imported"
    add_suggestion "导入真实 DouyinGameplayLuaFramework 后，再检查 游戏框架.prefab 和 NetSpawnObjects.asset 是否存在并已接入场景。"
    return
  fi

  if has_file "Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab"; then
    pass "Framework prefab present: Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab"
  else
    warn "Framework prefab missing: Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab"
    add_suggestion "确认真实框架资源已导入，并检查 游戏框架.prefab 是否位于 Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/。"
  fi

  if has_file "Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset"; then
    pass "NetSpawn asset present: Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset"
  else
    warn "NetSpawn asset missing: Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset"
    add_suggestion "确认真实框架资源已导入，并检查 NetSpawnObjects.asset 是否位于 Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/。"
  fi
}

check_onnetspawned_network_guards() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local results
  results=$(
    while IFS= read -r file; do
      [ -n "$file" ] || continue
      awk '
        BEGIN {
          in_block = 0
          block_start = 0
          block_has_guard = 0
          block_has_risky = 0
          block_risky_line = 0
          block_risky_text = ""
        }

        function flush_block() {
          if (in_block && block_has_risky && !block_has_guard) {
            printf "%s:%d:%d:%s\n", FILENAME, block_start, block_risky_line, block_risky_text
          }
          in_block = 0
          block_start = 0
          block_has_guard = 0
          block_has_risky = 0
          block_risky_line = 0
          block_risky_text = ""
        }

        /^[[:space:]]*function[[:space:]]+.*OnNetSpawned[[:space:]]*\(/ {
          flush_block()
          in_block = 1
          block_start = FNR
          next
        }

        in_block && /^[[:space:]]*function[[:space:]]+/ {
          flush_block()
        }

        in_block {
          if ($0 ~ /DouyinNetService[[:space:]]*\.[[:space:]]*isNetworkSettled/ ||
              $0 ~ /DouyinNetService[[:space:]]*\.[[:space:]]*OnNetworkSettled[[:space:]]*\(/) {
            block_has_guard = 1
          }

          if (!block_has_risky &&
              ($0 ~ /DouyinActorService[[:space:]]*\.[[:space:]]*GetLocalActor[[:space:]]*\(/ ||
               $0 ~ /DouyinPlayerService[[:space:]]*\.[[:space:]]*GetLocalPlayer[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*GetOwner[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*HasOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*RequestOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SetOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SetOwner[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToAll[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToOthers[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToOwner[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToTarget[[:space:]]*\(/)) {
            block_has_risky = 1
            block_risky_line = FNR
            block_risky_text = $0
          }

          if ($0 ~ /^[[:space:]]*end[[:space:]]*$/) {
            flush_block()
          }
        }

        END {
          flush_block()
        }
      ' "$file"
    done <<EOF
$files
EOF
  )

  if [ -z "$results" ]; then
    pass "Lua timing check: no obvious OnNetSpawned network-guard issues detected"
    return
  fi

  warn "Lua timing check found OnNetSpawned blocks using network/player APIs without visible network-settled guard"
  while IFS= read -r result; do
    [ -n "$result" ] || continue
    local file_path block_line risky_line relative_path remainder
    file_path=${result%%:*}
    remainder=${result#*:}
    block_line=${remainder%%:*}
    remainder=${remainder#*:}
    risky_line=${remainder%%:*}
    relative_path=${file_path#$TARGET_DIR/}
    warn "Potential timing risk: ${relative_path}:${risky_line} in OnNetSpawned (block starts at line ${block_line})"
    add_suggestion "检查 ${relative_path}:${risky_line} 是否需要在 OnNetSpawned 中增加 DouyinNetService.isNetworkSettled 判断，或改为监听 DouyinNetService.OnNetworkSettled。"
  done <<EOF
$results
EOF
}

check_unity_lifecycle_network_guards() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local results
  results=$(
    while IFS= read -r file; do
      [ -n "$file" ] || continue
      awk '
        BEGIN {
          in_block = 0
          block_start = 0
          block_name = ""
          block_has_guard = 0
          block_has_risky = 0
          block_risky_line = 0
        }

        function flush_block() {
          if (in_block && block_has_risky && !block_has_guard) {
            printf "%s:%s:%d:%d\n", FILENAME, block_name, block_start, block_risky_line
          }
          in_block = 0
          block_start = 0
          block_name = ""
          block_has_guard = 0
          block_has_risky = 0
          block_risky_line = 0
        }

        /^[[:space:]]*function[[:space:]]+(Awake|OnEnable|Start|Update)[[:space:]]*\(/ {
          flush_block()
          in_block = 1
          block_start = FNR
          block_name = $0
          sub(/^[[:space:]]*function[[:space:]]+/, "", block_name)
          sub(/[[:space:]]*\(.*/, "", block_name)
          next
        }

        in_block && /^[[:space:]]*function[[:space:]]+/ {
          flush_block()
        }

        in_block {
          if ($0 ~ /DouyinNetService[[:space:]]*\.[[:space:]]*isNetworkSettled/ ||
              $0 ~ /DouyinNetService[[:space:]]*\.[[:space:]]*OnNetworkSettled[[:space:]]*\(/) {
            block_has_guard = 1
          }

          if (!block_has_risky &&
              ($0 ~ /:[[:space:]]*HasOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*GetOwner[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*RequestOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SetOwnership[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToAll[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToOthers[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToOwner[[:space:]]*\(/ ||
               $0 ~ /:[[:space:]]*SendMessageToTarget[[:space:]]*\(/ ||
               $0 ~ /DouyinActorService[[:space:]]*\.[[:space:]]*GetLocalActor[[:space:]]*\(/)) {
            block_has_risky = 1
            block_risky_line = FNR
          }

          if ($0 ~ /^[[:space:]]*end[[:space:]]*$/) {
            flush_block()
          }
        }

        END {
          flush_block()
        }
      ' "$file"
    done <<EOF
$files
EOF
  )

  if [ -z "$results" ]; then
    pass "$(rule_label "DVR-RULE-NET-002")Unity lifecycle network guard check found no obvious issues"
    return
  fi

  warn "$(rule_label "DVR-RULE-NET-002")Unity lifecycle check found network API usage without visible isNetworkSettled guard"
  while IFS= read -r result; do
    [ -n "$result" ] || continue
    local file_path block_name block_line risky_line relative_path remainder
    file_path=${result%%:*}
    remainder=${result#*:}
    block_name=${remainder%%:*}
    remainder=${remainder#*:}
    block_line=${remainder%%:*}
    risky_line=${remainder##*:}
    relative_path=${file_path#$TARGET_DIR/}
    warn "$(rule_label "DVR-RULE-NET-002")Potential network timing risk: ${relative_path}:${risky_line} inside ${block_name}() (block starts at line ${block_line})"
    add_suggestion "检查 ${relative_path}:${risky_line} 是否需要先判断 DouyinNetService.isNetworkSettled，再调用网络相关 API。"
  done <<EOF
$results
EOF
}

check_varsync_usage_guards() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local early_results ownership_results
  early_results=$(
    while IFS= read -r file; do
      [ -n "$file" ] || continue
      awk '
        BEGIN {
          in_block = 0
          block_name = ""
          block_start = 0
        }

        /^[[:space:]]*function[[:space:]]+(Awake|Start)[[:space:]]*\(/ {
          in_block = 1
          block_start = FNR
          block_name = $0
          sub(/^[[:space:]]*function[[:space:]]+/, "", block_name)
          sub(/[[:space:]]*\(.*/, "", block_name)
          next
        }

        in_block && /^[[:space:]]*function[[:space:]]+/ {
          in_block = 0
        }

        in_block {
          if ($0 ~ /:[[:space:]]*GetValue[[:space:]]*\(/ || $0 ~ /:[[:space:]]*OnValueChange[[:space:]]*\(/) {
            printf "%s:%s:%d\n", FILENAME, block_name, FNR
            in_block = 0
          }
          if ($0 ~ /^[[:space:]]*end[[:space:]]*$/) {
            in_block = 0
          }
        }
      ' "$file"
    done <<EOF
$files
EOF
  )

  ownership_results=$(
    while IFS= read -r file; do
      [ -n "$file" ] || continue
      while IFS= read -r match_line; do
        [ -n "$match_line" ] || continue
        local line_no context
        line_no=${match_line%%:*}
        context=$(sed -n "$((line_no - 6 > 0 ? line_no - 6 : 1)),$((line_no + 1))p" "$file")
        if ! printf "%s\n" "$context" | rg -q 'HasOwnership[[:space:]]*\('; then
          printf "%s:%s\n" "$file" "$line_no"
        fi
      done <<EOF_MATCH
$(rg -n ':[[:space:]]*SetValue[[:space:]]*\(' "$file" || true)
EOF_MATCH
    done <<EOF
$files
EOF
  )

  if [ -z "$early_results" ] && [ -z "$ownership_results" ]; then
    pass "$(rule_label "DVR-RULE-SYNC-001")varSync timing/ownership check found no obvious issues"
    return
  fi

  if [ -n "$early_results" ]; then
    warn "$(rule_label "DVR-RULE-SYNC-001")Found GetValue/OnValueChange usage in Awake()/Start()"
    while IFS= read -r result; do
      [ -n "$result" ] || continue
      local file_path block_name line_no relative_path remainder
      file_path=${result%%:*}
      remainder=${result#*:}
      block_name=${remainder%%:*}
      line_no=${remainder##*:}
      relative_path=${file_path#$TARGET_DIR/}
      warn "$(rule_label "DVR-RULE-SYNC-001")Potential early varSync usage: ${relative_path}:${line_no} inside ${block_name}()"
      add_suggestion "检查 ${relative_path}:${line_no} 是否应改到 OnNetSpawned() 之后，或确认这里只是在做安全注册而不是依赖同步变量有效值。"
    done <<EOF
$early_results
EOF
  fi

  if [ -n "$ownership_results" ]; then
    warn "$(rule_label "DVR-RULE-SYNC-002")Found SetValue(...) without visible nearby HasOwnership() check"
    while IFS= read -r result; do
      [ -n "$result" ] || continue
      local file_path line_no relative_path
      file_path=${result%%:*}
      line_no=${result##*:}
      relative_path=${file_path#$TARGET_DIR/}
      warn "$(rule_label "DVR-RULE-SYNC-002")Potential ownership risk: ${relative_path}:${line_no} calls SetValue(...) without nearby HasOwnership()"
      add_suggestion "检查 ${relative_path}:${line_no} 是否应先判断 self:HasOwnership()，再写同步变量。"
    done <<EOF
$ownership_results
EOF
  fi
}

check_interaction_view_debug_logs() {
  if ! has_dir "Assets/GamePlay"; then
    return
  fi

  local files
  files=$(find "$TARGET_DIR/Assets/GamePlay" -type f -name "*View.lua" \
    ! -path "*/DouyinGameplayLuaFramework/*" 2>/dev/null || true)

  if [ -z "$files" ]; then
    return
  fi

  local found_issue=0
  while IFS= read -r file; do
    [ -n "$file" ] || continue
    local relative_path
    relative_path=${file#$TARGET_DIR/}

    if ! rg -q 'function[[:space:]]+(OnPlayerTriggerEnter|OnActorTriggerEnter|OnPlayerCollisionEnter|OnActorCollisionEnter)[[:space:]]*\(' "$file"; then
      continue
    fi

    if ! rg -q 'debug_log[[:space:]]*\(' "$file"; then
      warn "$(rule_label "DVR-RULE-RUNTIME-008")Interaction view lacks visible debug_log(...) helper usage: $relative_path"
      add_suggestion "检查 ${relative_path}，至少补齐 Awake/Start、触发入口、状态快照和系统调用结果这几类最小调试日志。"
      found_issue=1
      continue
    fi

    if ! rg -q 'function[[:space:]]+Awake[[:space:]]*\(|function[[:space:]]+Start[[:space:]]*\(' "$file"; then
      warn "$(rule_label "DVR-RULE-RUNTIME-008")Interaction view is missing visible Awake()/Start() lifecycle hooks: $relative_path"
      add_suggestion "检查 ${relative_path}，至少保留 Awake() 或 Start() 作为最小运行时诊断入口。"
      found_issue=1
    fi

    if ! rg -q 'debug_log[[:space:]]*\([[:space:]]*"[^"]*(Awake|Start|OnPlayerTriggerEnter|OnActorTriggerEnter|OnPlayerCollisionEnter|OnActorCollisionEnter)' "$file"; then
      warn "$(rule_label "DVR-RULE-RUNTIME-008")Interaction view lacks visible lifecycle/entry debug logs: $relative_path"
      add_suggestion "检查 ${relative_path}，确保调试日志至少覆盖 Awake/Start 和 Trigger/Collision 入口。"
      found_issue=1
    fi

    if ! rg -q 'debug_log[[:space:]]*\([[:space:]]*"[^"]*(state|success|failed|skip|cooldown)' "$file"; then
      warn "$(rule_label "DVR-RULE-RUNTIME-008")Interaction view lacks visible state/result debug logs: $relative_path"
      add_suggestion "检查 ${relative_path}，确保调试日志覆盖状态快照和系统调用结果，例如 state/success/failed。"
      found_issue=1
    fi
  done <<EOF
$files
EOF

  if [ "$found_issue" -eq 0 ]; then
    pass "$(rule_label "DVR-RULE-RUNTIME-008")Interaction view debug-log check found no obvious gaps"
  fi
}

check_codegen_guardrails() {
  local playbook="docs/douyin-vworld-codegen-playbook.md"
  if ! has_file "$playbook"; then
    fail "Codegen playbook missing: $playbook"
    return
  fi

  if rg -q '^## Generation-Time Hard Constraints$' "$TARGET_DIR/$playbook"; then
    pass "Codegen playbook defines Generation-Time Hard Constraints"
  else
    fail "Codegen playbook missing Generation-Time Hard Constraints section"
  fi

  if rg -q '^## Generation-Time Checklists$' "$TARGET_DIR/$playbook" && \
     rg -q '^### `lua-programmer` 生成前必须显式检查$' "$TARGET_DIR/$playbook" && \
     rg -q '^### `unity-configurer` 生成前必须显式检查$' "$TARGET_DIR/$playbook"; then
    pass "Codegen playbook defines role-specific generation checklists"
  else
    fail "Codegen playbook is missing role-specific generation checklists"
  fi

  local missing_rules=0
  local rule_id
  for rule_id in \
    DVR-RULE-ENTRY-001 \
    DVR-RULE-LIFECYCLE-002 \
    DVR-RULE-EVENT-003 \
    DVR-RULE-RUNTIME-005 \
    DVR-RULE-RUNTIME-008 \
    DVR-RULE-MCP-REF-002 \
    DVR-RULE-SYNC-001
  do
    if rg -q "$rule_id" "$TARGET_DIR/$playbook"; then
      pass "Codegen playbook references $rule_id"
    else
      warn "Codegen playbook does not reference $rule_id"
      missing_rules=1
    fi
  done

  if [ "$missing_rules" -eq 1 ]; then
    add_suggestion "补齐 codegen playbook 中的 generation-time hard constraints，使入口/事件/同步/MCP/交互壳规则在首次生成阶段即可命中。"
  fi
}

check_feature_contract_guardrails() {
  local contract_path="docs/elemental-tycoon-lua-unity-contract.md"
  if ! has_file "$contract_path"; then
    warn "Feature contract missing: $contract_path"
    add_suggestion "补齐 elemental-tycoon feature contract，并把 Lua / Unity 交互壳约束写进去。"
    return
  fi

  if rg -q '^### Interactive Prefab Shell Contract$' "$TARGET_DIR/$contract_path"; then
    pass "Feature contract defines Interactive Prefab Shell Contract"
  else
    fail "$(rule_label "DVR-RULE-RUNTIME-004")Feature contract missing Interactive Prefab Shell Contract section"
    add_suggestion "在 $contract_path 中加入 Interactive Prefab Shell Contract，固定自动触碰类对象的 prefab 壳。"
  fi

  local missing_shell_rule=0
  local shell_pattern
  for shell_pattern in \
    'DouyinNetworkGuid' \
    'DouyinScript' \
    'Rigidbody' \
    'BoxCollider \(isTrigger = true\)' \
    'SolidCollider' \
    'BoxCollider \(isTrigger = false\)' \
    'root trigger 不能被 `SolidCollider` 完全包在里面' \
    '不允许用 root scale pulse 驱动交互反馈'
  do
    if rg -q "$shell_pattern" "$TARGET_DIR/$contract_path"; then
      pass "Feature contract covers shell item: $shell_pattern"
    else
      warn "$(rule_label "DVR-RULE-RUNTIME-005")Feature contract is missing shell item: $shell_pattern"
      missing_shell_rule=1
    fi
  done

  if [ "$missing_shell_rule" -eq 1 ]; then
    add_suggestion "补齐 interactive prefab shell contract 的 root/child 结构、trigger-vs-solid 关系和 root-scale 约束。"
  fi
}

check_runtime_debug_artifact_guardrails() {
  local artifact_doc="docs/runtime-artifact-convention.md"
  local version_doc="docs/unity-debug-versioning-protocol.md"

  if has_file "$artifact_doc" && \
     rg -q '^### `snapshots/`$' "$TARGET_DIR/$artifact_doc" && \
     rg -q 'before / after' "$TARGET_DIR/$artifact_doc"; then
    pass "$(rule_label "DVR-RULE-RUNTIME-009")Runtime artifact convention requires snapshots for Unity structural debug"
  else
    warn "$(rule_label "DVR-RULE-RUNTIME-009")Runtime artifact convention does not clearly require snapshots for Unity structural debug"
    add_suggestion "在 docs/runtime-artifact-convention.md 中明确要求 Unity 结构调试保留 snapshots/ 以及 before/after 记录。"
  fi

  if has_file "$version_doc" && \
     rg -q 'single-variable|单变量实验' "$TARGET_DIR/$version_doc" && \
     rg -q 'before / after snapshot|before / after 快照|before_snapshot|after_snapshot' "$TARGET_DIR/$version_doc"; then
    pass "$(rule_label "DVR-RULE-RUNTIME-009")Unity debug versioning protocol defines single-variable experiments and snapshots"
  else
    warn "$(rule_label "DVR-RULE-RUNTIME-009")Unity debug versioning protocol is missing or incomplete"
    add_suggestion "补齐 docs/unity-debug-versioning-protocol.md，明确单变量实验、before/after snapshot 和日志对照要求。"
  fi
}

find_primary_scene() {
  if has_file "Assets/Scenes/MainWorld.unity"; then
    printf "%s\n" "$TARGET_DIR/Assets/Scenes/MainWorld.unity"
    return
  fi

  if has_dir "Assets/Scenes"; then
    find "$TARGET_DIR/Assets/Scenes" -type f -name "*.unity" 2>/dev/null | sort | head -1
    return
  fi

  find "$TARGET_DIR/Assets" -type f -name "*.unity" 2>/dev/null | sort | head -1
}

get_guid_from_meta() {
  local meta_path="$1"
  if [ ! -f "$meta_path" ]; then
    return
  fi

  awk '/^guid: / { print $2; exit }' "$meta_path"
}

check_scene_configuration() {
  if ! has_dir "Assets"; then
    return
  fi

  local scene_file
  scene_file=$(find_primary_scene)

  if [ -z "${scene_file:-}" ]; then
    warn "No Unity scene found under Assets/; scene-level configuration checks skipped"
    add_suggestion "补一个主场景，例如 Assets/Scenes/MainWorld.unity，并配置 DouyinWorldRoot / 游戏框架 / Plane。"
    return
  fi

  local relative_scene
  relative_scene=${scene_file#$TARGET_DIR/}
  pass "Primary scene selected for configuration checks: $relative_scene"

  if rg -q '^  m_Name: DouyinWorldRoot$|propertyPath: m_Name$' "$scene_file" && \
     rg -q '^  m_Name: DouyinWorldRoot$|value: DouyinWorldRoot$' "$scene_file"; then
    local worldroot_count
    worldroot_count=$(rg -c '^  m_Name: DouyinWorldRoot$' "$scene_file" || true)
    if [ "${worldroot_count:-0}" -eq 1 ]; then
      pass "$(rule_label "DVR-RULE-SCENE-001")Scene contains exactly one DouyinWorldRoot: $relative_scene"
    elif [ "${worldroot_count:-0}" -gt 1 ]; then
      fail "$(rule_label "DVR-RULE-SCENE-001")Scene appears to contain multiple DouyinWorldRoot objects: $relative_scene"
      add_suggestion "在 $relative_scene 中只保留一个 DouyinWorldRoot。"
    else
      pass "$(rule_label "DVR-RULE-SCENE-001")Scene contains DouyinWorldRoot: $relative_scene"
    fi
  else
    warn "$(rule_label "DVR-RULE-SCENE-001")Scene does not contain obvious DouyinWorldRoot marker: $relative_scene"
    add_suggestion "在 $relative_scene 中确认 DouyinWorldRoot 存在且唯一。"
  fi

  if rg -q '^  m_Name: Plane$' "$scene_file"; then
    pass "Scene contains Plane ground object: $relative_scene"
  else
    warn "Scene does not contain obvious Plane object: $relative_scene"
    add_suggestion "在 $relative_scene 中补一个 Plane，避免默认出生后掉落。"
  fi

  local custom_scripts_path
  custom_scripts_path=$(awk -F': ' '/^[[:space:]]*CustomScriptsPath:/ { print $2; exit }' "$scene_file")
  if [ -z "${custom_scripts_path:-}" ]; then
    custom_scripts_path=$(awk '
      /propertyPath: CustomScriptsPath/ { capture=1; next }
      capture && /^[[:space:]]*value:/ {
        sub(/^[[:space:]]*value:[[:space:]]*/, "", $0)
        print
        exit
      }
    ' "$scene_file")
  fi
  if [ "${custom_scripts_path:-}" = "Assets/GamePlay" ]; then
    pass "$(rule_label "DVR-RULE-LOADER-001")Scene CustomScriptsPath points to Assets/GamePlay"
  elif [ -z "${custom_scripts_path:-}" ]; then
    warn "$(rule_label "DVR-RULE-LOADER-001")Scene CustomScriptsPath is empty in $relative_scene"
    add_suggestion "把 $relative_scene 中 DouyinScriptLoader 的 Custom Scripts Folder 指到 Assets/GamePlay。"
  else
    warn "$(rule_label "DVR-RULE-LOADER-001")Scene CustomScriptsPath points to non-standard path: $custom_scripts_path"
    add_suggestion "检查 $relative_scene 中 Custom Scripts Folder，标准值应为 Assets/GamePlay。"
  fi

  local netspawn_guid
  netspawn_guid=$(awk '
    /NetSpawnObjectAsset:/ {
      if (match($0, /guid: [0-9a-f]+/)) {
        print substr($0, RSTART + 6, RLENGTH - 6)
        exit
      }
    }
    /propertyPath: NetSpawnObjectAsset/ { capture=1; next }
    capture && /objectReference:/ {
      if (match($0, /guid: [0-9a-f]+/)) {
        print substr($0, RSTART + 6, RLENGTH - 6)
        exit
      }
    }
  ' "$scene_file")

  if [ -n "${netspawn_guid:-}" ]; then
    local netspawn_meta
    netspawn_meta=$(rg -l "^guid: ${netspawn_guid}\$" "$TARGET_DIR/Assets" -g '*.meta' | head -1 || true)
    if [ -n "$netspawn_meta" ]; then
      pass "$(rule_label "DVR-RULE-SPAWN-001")Scene NetSpawnObjectAsset bound to $(dirname "${netspawn_meta#$TARGET_DIR/}")/$(basename "${netspawn_meta%.meta}")"
    else
      warn "$(rule_label "DVR-RULE-SPAWN-001")Scene references NetSpawnObjectAsset guid=$netspawn_guid but asset path could not be resolved"
      add_suggestion "检查 $relative_scene 中 DouyinWorldRoot 的 NetSpawnObjectAsset 绑定是否有效。"
    fi
  else
    warn "$(rule_label "DVR-RULE-SPAWN-001")Scene does not expose a readable NetSpawnObjectAsset binding: $relative_scene"
    add_suggestion "检查 $relative_scene 中 DouyinWorldRoot 是否已绑定 NetworkSpawnConfig.asset 或 NetSpawnObjects.asset。"
  fi

  if has_file "Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab"; then
    local framework_guid
    framework_guid=$(get_guid_from_meta "$TARGET_DIR/Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab.meta")

    if [ -n "${framework_guid:-}" ] && rg -q "$framework_guid" "$scene_file"; then
      pass "Scene contains direct reference to 游戏框架.prefab"
    else
      warn "Scene does not show direct 游戏框架.prefab reference in YAML"
      add_suggestion "如果项目使用自定义接线或已解包 prefab，请在 Unity Inspector 中确认框架对象已真正进入场景。"
    fi
  fi
}

print_summary() {
  echo
  echo "=== Summary ==="
  echo "PASS: $PASS_COUNT"
  echo "WARN: $WARN_COUNT"
  echo "FAIL: $FAIL_COUNT"

  if [ "$MODE" = "project" ] && [ -n "$SUGGESTIONS" ]; then
    echo
    echo "=== Suggested Fixes ==="
    printf "%s\n" "$SUGGESTIONS"
  fi

  if [ "$FAIL_COUNT" -gt 0 ]; then
    echo
    echo "Result: FAILED"
    exit 1
  fi

  echo
  echo "Result: OK"
  exit 0
}

main() {
  if [ ! -d "$TARGET_DIR" ]; then
    echo "Target directory does not exist: $TARGET_DIR" >&2
    exit 2
  fi

  print_header
  detect_mode
  detect_project_profile

  echo "Mode: $MODE"
  echo

  case "$MODE" in
    project)
      run_project_checks
      ;;
    system)
      run_system_repo_checks
      ;;
    *)
      echo "Invalid mode: $MODE" >&2
      exit 2
      ;;
  esac

  print_summary
}

main
