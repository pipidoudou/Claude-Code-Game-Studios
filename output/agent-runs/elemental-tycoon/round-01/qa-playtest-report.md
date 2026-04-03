# Elemental Tycoon Round 01 QA Playtest Report

## Session Info

- Date: `2026-04-01`
- Feature: `elemental-tycoon`
- Round: `round-01`
- Session Type: `flagship sample path validation`

## Test Focus

本轮 QA 重点不是验证最终功能已实现，而是验证：

- 当前工作室工件是否已经足够支撑完整玩家主路径
- 哪些风险还停留在“结构正确但体验未证实”
- 哪些问题应直接进入 Round 02

## Player Path Coverage

### 1. Enter The Base

状态：`covered by design + contract`

结论：

- 玩家出生点、基地核心、第一类建造位都已有明确对象命名
- 但仍未经过真实玩家体验验证“第一眼是否足够清楚”

### 2. Understand First Goal

状态：`partially covered`

结论：

- `ObjectiveText` 已被纳入 HUD 结构
- 但文案是否足够清晰，仍是 QA 风险点

### 3. Start Economy Loop

状态：`covered by system design`

结论：

- 经济系统职责和 HUD 数据来源已明确
- 仍需后续真实实现与 playtest 来验证反馈节奏

### 4. Upgrade Or Expand

状态：`partially covered`

结论：

- 建造位状态和提示结构已明确
- 但升级反馈是否足够直观，仍需后续验证

### 5. Reach Battle Gate

状态：`covered by contract`

结论：

- `ET_BattleGate_Alpha` 与 `BattleGateView` 已固定
- 仍需后续验证玩家是否会自然理解“为什么现在去打”

### 6. Return Reward To Economy

状态：`risk remains`

结论：

- 奖励回流在系统、UI、技术美术三层都已经有映射
- 但当前仍是首轮高风险体验点

## Top Blockers

1. `HUDRoot` 的真实落地和提示可读性仍未被场景层验证
2. 战斗奖励回流虽然结构清晰，但体验价值仍未被证明
3. 目前 QA 还没有真实运行时数据，只能先锁定体验风险而不能结案

## Severity Assessment

### High

- `HUD / current objective / prompt readability`

原因：

- 如果玩家不知道当前最该做什么，旗舰样本主路径会立刻断掉

### Medium

- `battle reward clarity`
- `build / upgrade feedback readability`

### Low

- 占位资源美术质量本身

原因：

- 当前首轮优先级是识别度和可理解性，不是终版品质

## Recommended Round-02 Focus

1. 优先让 `ET_HUDRoot` 真正落到可回读状态
2. 让建造、战斗、奖励三个提示链形成一致语言
3. 在下一轮把“奖励为什么重要”做成更强反馈

## QA Exit Criteria

- QA 已经把问题从“有没有工件”推进到“玩家路径哪里仍会断”
- 这些问题可以直接被 reconciliation 消费成下一轮 follow-up task
