# Elemental Tycoon Orchestrator Module Dispatch Template

## Purpose

这份模板用于 `orchestrator` 在模块化仿真模式下做统一派发与 gate 判断。

## Template Header

- feature: `elemental-tycoon`
- phase: `module-simulation`
- round: `<round-id>`
- simulation_module_id: `<module-id>`
- module_type: `<module-type>`
- workflow_mode: `master_planned`
- rule_focus: `<rule-id-list>`

## Pre-Dispatch Gate Checklist

### Gate G1: Metadata Integrity

- `simulation_module_id` 已填
- `module_type` 已填
- `rule_focus` 已填（至少 3 条）
- `workflow_mode = master_planned`
- `reusable_pattern_output` 已声明

### Gate G2: Rule Alignment

- task-pack 的 `must_follow_rules` 与 `rule_focus` 对齐
- validation 计划包含 `violated_rules` 回写
- reconciliation 计划包含 `pattern_promoted` / `next_module_dispatch_ready`

### Gate G3: Scope Integrity

- 本轮仅覆盖单模块目标
- 本轮 `must_not_change` 没有越界
- 未重开主路线规划

## Dispatch Body Template

### D1 Producer

- 目标：冻结本轮 delta scope 与风险
- 输出：scope frame（模块版）

### D2 Architect

- 目标：校验字段完整与规则映射
- 输出：contract delta note

### D3 Implementation Roles

- 目标：按模块类型执行实现（Lua / Unity / UI / art）
- 输出：execution artifacts

### D4 Review Checker

- 目标：输出 `violated_rules`、`root_cause_level`、`first_pass_rule_result`
- 输出：validation report

### D5 QA Tester

- 目标：输出主路径 + 异常路径结论
- 输出：QA report

### D6 Orchestrator Reconciliation

- 目标：输出下一步决策与模式沉淀状态
- 输出：reconciliation

## Reconciliation Gate

必须满足：

- `pattern_promoted` 已填
- `pattern_scope` 已填
- `next_module_dispatch_ready` 已填
- 若阻断项存在，`next_module_dispatch_ready = false`

## Decision Table

| Condition | Decision |
|------|------|
| 阻断项为 0 且四件套齐全 | `advance_module` |
| 有阻断项但根因清晰 | `fix_then_repeat` |
| 根因不清或字段缺失 | `escalate_for_clarification` |

## Runtime Writeback Requirement

完成每轮后必须回写：

- `output/agent-runs/elemental-tycoon/<round>/status.json`
- `output/agent-runs/elemental-tycoon/<round>/run-log.md`
- `output/agent-runs/elemental-tycoon/<round>/validation-report.json`
- `output/agent-runs/elemental-tycoon/<round>/reconciliation.json`

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化模块化仿真派发模板` | `Codex` |
