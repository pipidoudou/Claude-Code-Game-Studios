# Coin Collection Round 01 Execution Pack

## Purpose

这份文档定义 `Coin Collection` 的第一轮执行包。

它不是新的事实来源，而是把当前已经准备好的工件，压成一轮真正可发起的执行计划。

目标是让 `orchestrator` 可以正式开始第一轮，而不是继续停留在“工件已准备好”的状态。

## Round Goal

Round 01 只做一件事：

`发起 Coin Collection Phase 1 的第一轮 Agent 执行，并收集第一份真实验证结果。`

这一轮的重点不是把游戏做完，而是验证：

- 这套任务链能不能真的被派发
- 这套工件链能不能支撑一次完整回合
- 第一次真实执行后，系统会暴露哪些缺口

## Preconditions

开始前应满足：

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md) 已存在
- [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md) 已存在
- [docs/coin-collection-validation-report.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-validation-report.md) 已存在
- [docs/coin-collection-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-dispatch-pack.md) 已存在
- [docs/coin-collection-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-orchestrator-runboard.md) 已存在

## Gate

Round 01 开始前先运行：

```bash
bash tools/check-coin-collection-artifacts.sh
```

只有 gate 通过，才进入正式派发。

## Round 01 Dispatch Scope

本轮建议纳入的角色：

1. `architect`
2. `lua-programmer`
3. `unity-configurer`
4. `ui-art`
5. `review-checker`

本轮暂不要求：

- 更复杂的多轮 UI 视觉打磨
- 多个并行玩法子系统
- 高保真资源接入

## Round 01 Task List

### R1-T1

- Role: `architect`
- Source Task: `coin.t1.contract-freeze`
- Expected Outcome:
  - 契约冻结
  - 命名和边界明确
  - 可供执行角色直接消费

### R1-T2

- Role: `lua-programmer`
- Source Task: `coin.t2.lua-scaffold`
- Expected Outcome:
  - `Coin Collection` 最小 Lua 脚手架形成

### R1-T3

- Role: `unity-configurer`
- Source Task: `coin.t3.unity-scene-wiring`
- Expected Outcome:
  - `CoinCollectionManagers`
  - `Coin_001`
  - 关键脚本挂载和触发器接线

### R1-T4

- Role: `ui-art`
- Source Task: `coin.t4.ui-placeholder`
- Expected Outcome:
  - 最小 `CoinBillboard` 占位方案

### R1-T5

- Role: `review-checker`
- Source Task: `coin.t5.validation`
- Expected Outcome:
  - 第一份真实验证报告
  - symptom 与 `root_cause` 层级同时明确

## Exit Criteria

当且仅当下面条件满足，Round 01 才算完成：

- 第一轮执行已派发
- 至少有一份真实验证结果被收集
- `architect` 可以基于真实结果做一次 reconciliation

换句话说：

Round 01 的完成标准不是“功能做完”，而是“系统完成了第一轮闭环”。

## Expected Artifacts After Round 01

本轮结束后，理想情况下应新增或更新：

- 真实 Lua 脚手架文件
- 真实场景接线结果
- 第一份真实验证报告
- 第一份真实 reconciliation 输出

后续建议放在：

```text
output/agent-runs/coin-collection/
```

## Orchestrator Questions For Round 01

本轮结束后，主控应重点回答：

1. 哪个角色最容易缺上下文
2. 哪个工件最容易漂移
3. 哪类验证最先失效
4. 哪些边界说明仍然不够清楚

这些答案将决定 Round 02 应该补系统，还是补实现。

如果本轮验证报告已给出 `root_cause.level`，Round 02 的默认分派也应先按该层级决定。

## Relationship To Other Docs

- 分发视图见 [docs/coin-collection-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-dispatch-pack.md)
- 主控看板见 [docs/coin-collection-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-orchestrator-runboard.md)
- Reconciliation 规则见 [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection Round 01 执行包` | `Codex` |
| `2026-04-01` | `补充 Round 01 验证结果应包含 root_cause 分层` | `Codex` |
