# Elemental Tycoon Producer Execution Sequence

## Purpose

这份文档定义模块化仿真模式下 `producer` 的统一执行序列和风险清单。

## Execution Sequence

### Step 1: Select Module

输入：

- [docs/elemental-tycoon-module-capability-map.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-module-capability-map.md)
- 当前 round 的未覆盖模块列表

输出：

- 本轮 `simulation_module_id`
- 本轮 `module_type`
- 本轮 `rule_focus`

规则：

- 必须优先选择“开发内容显著不同”的未覆盖模块
- 连续两轮不得选择同一 `module_type`，除非存在 blocker

### Step 2: Define Delta Scope

输入：

- 统一主契约
- 上一轮 reconciliation

输出：

- 本轮仅允许的 delta 变更边界
- 本轮 must_not_change 列表

规则：

- 不重开上游主规划
- 不扩到其他模块目标

### Step 3: Freeze Handoff Sequence

固定派发顺序：

1. `producer`
2. `architect`
3. `lua-programmer` 或 `unity-configurer`（按模块类型决定先后）
4. `ui-art` / `technical-artist`（按模块需要）
5. `review-checker`
6. `qa-tester`
7. `orchestrator`

### Step 4: Gate Before Dispatch

本轮派发前必须满足：

- task-pack 字段完整
- rule_focus 不为空
- workflow_mode 固定为 `master_planned`

### Step 5: Round Exit Decision

完成判断：

- execution / validation / QA / reconciliation 四件套齐全
- `project_rule_gate` 通过
- 关键违规有根因归类

否则：

- 不允许进入下一模块

## Risk Register

| Risk ID | Description | Owner | Trigger | Control |
|------|------|------|------|------|
| `R1` | round 重新承担主路线设计 | `producer` | scope 中出现新增主路线目标 | 直接回退为 delta 范围 |
| `R2` | 模块字段缺失导致工件不可追溯 | `architect` | task-pack / validation 缺关键字段 | gate 拒绝派发 |
| `R3` | 规则命中退化，重复违规横向复制 | `review-checker` | `repeat_violation_from_previous_modules` 增长 | 强制修复后复验 |
| `R4` | QA 只验 happy path，遗漏可读性和异常路径 | `qa-tester` | QA 报告无异常路径结论 | 阻断收口 |
| `R5` | UI 与 world-space 混用导致合规风险 | `ui-art` + `unity-configurer` | HUD 使用 TextMesh 伪装屏幕 UI | 强制按 UI 规则复核 |

## Producer Decision Rule

优先级固定：

1. 平台规范
2. 流程稳定
3. 模块覆盖差异
4. 体验增强

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化模块化仿真执行序列和风险清单` | `Codex` |
