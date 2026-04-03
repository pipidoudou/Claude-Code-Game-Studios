# Coin Collection Agent Dispatch Pack

## Purpose

这份文档把 `Coin Collection` 当前的任务包再压缩成“可直接派发给 Agent 的执行简报”。

它的作用不是替代：

- [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)
- [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json)

而是作为主控在真正分发任务前的最后一层“可投递格式”。

## When To Use

适用于：

- `orchestrator` 已确认 task pack alignment gate 通过
- 准备把任务真正交给 `architect`、`lua-programmer`、`unity-configurer`、`ui-art`、`review-checker`
- 希望每个 Agent 一眼看清自己的目标、输入、产出和边界

## Pre-Dispatch Gate

分发前先确认：

```bash
bash tools/check-coin-collection-artifacts.sh
```

如果这条总入口没过，不建议继续派发。

## Shared Context

所有执行 Agent 共享下面前提：

- Feature: `Coin Collection`
- Phase: `phase1`
- Scene: `Assets/Scenes/SampleScene.unity`
- Contract: [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- Human Task Pack: [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)
- Structured Task Pack: [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json)

共享约束：

- 只围绕 `Phase 1` 最小闭环工作
- 不新增契约外命名
- 命名变化先回写契约
- 未被授权的对象、模块、资源不要擅自扩展

## Dispatch Order

推荐派发顺序：

1. `architect`
2. `lua-programmer`
3. `unity-configurer`
4. `ui-art`
5. `review-checker`
6. `architect` / `orchestrator` 进入 reconciliation

## D1 Architect

### Task

- `task_id`: `coin.t1.contract-freeze`
- 目标：固定 `Coin Collection` Phase 1 的命名、模块、场景对象和验收标准

### Inputs

- `/Users/tiger/Desktop/CoinCollection-GDD.md`
- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### Must Produce

- 更新后的 [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### Must Not Change

- 不直接写 Lua 文件
- 不直接改 Unity 场景

### Validation

- 契约中包含 Scene、Lua、UI、Validation 四块内容

### Handoff

- `lua-programmer`
- `unity-configurer`
- `ui-art`

## D2 Lua Programmer

### Task

- `task_id`: `coin.t2.lua-scaffold`
- 目标：按契约生成 `Coin Collection` 的最小 Lua 脚手架

### Inputs

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- [tools/check-douyin-vworld-project.sh](/Users/_work/code/Claude-Code-Game-Studios/tools/check-douyin-vworld-project.sh)

### Must Produce

- `Assets/GamePlay/TestCodex01/Systems/CoinCollectionSystem.lua`
- `Assets/GamePlay/TestCodex01/Systems/CoinCollectionSystemRegister.lua`
- `Assets/GamePlay/TestCodex01/Model/CoinCollectionModel.lua`
- `Assets/GamePlay/TestCodex01/Views/CoinTriggerView.lua`
- `Assets/GamePlay/TestCodex01/Views/CoinBillboardView.lua`
- `Assets/GamePlay/TestCodex01/Config/CoinCollectionConfig.lua`

### Must Not Change

- 不改场景对象名
- 不新增契约外模块

### Validation

- Register、Base init、listener teardown 等规则通过

### Handoff

- `review-checker`
- `unity-configurer`

## D3 Unity Configurer

### Task

- `task_id`: `coin.t3.unity-scene-wiring`
- 目标：按契约完成 `Coin Collection` Phase 1 的最小场景接线

### Inputs

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- `Assets/Scenes/SampleScene.unity`

### Must Produce

- `CoinCollectionManagers`
- `Coin_001`

### Must Not Change

- 不修改契约外命名
- 不扩展无关玩法对象

### Validation

- 对象存在、脚本已挂、Collider 为 Trigger

### Handoff

- `unity-inspector`
- `review-checker`

## D4 UI Art

### Task

- `task_id`: `coin.t4.ui-placeholder`
- 目标：提供 Phase 1 可用的最小金币显示 UI 占位方案

### Inputs

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### Must Produce

- `CoinBillboard placeholder plan`

### Must Not Change

- 不擅自改系统事件命名
- 不引入复杂美术依赖

### Validation

- 契约可回填 UI 名称、数据来源和绑定点

### Handoff

- `lua-programmer`
- `unity-configurer`

## D5 Review Checker

### Task

- `task_id`: `coin.t5.validation`
- 目标：检查 Lua 和 Unity 场景是否同时符合契约

### Inputs

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- checker + MCP 回读

### Must Produce

- checker 结果
- MCP 回读结果
- 偏差清单

### Must Not Change

- 不自行改需求
- 不自行重命名

### Validation

- 输出同时包含通过项和偏差项
- 输出应尽量遵循 `Symptoms / Preconditions Checked / Root Cause Analysis / Deviations / Recommended Actions`
- 如果报告给出 `root_cause.level`，后续 reconciliation 必须显式消费

### Handoff

- `architect`

## D6 Reconciliation

### Task

- `task_id`: `coin.t6.reconciliation`
- 目标：根据验证结果更新契约与下一轮任务

### Inputs

- T5 验证报告
- [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md)

### Must Produce

- 更新后的契约和下一轮任务包
- 如有结构化运行态工件，同时补 `source_root_cause_level`
- 如 follow-up 已按根因层级重排，标记 `root_cause_applied`

### Must Not Change

- 不跳过验证结果直接宣布完成

### Validation

- 契约、任务包、偏差修复方向三者一致
- follow-up task 的 owner 和 goal 不与 `source_report.root_cause.level` 冲突

### Handoff

- `orchestrator`

## Operator Note

如果未来开始用自动化分发，这份文档最适合作为：

- 人工 review 的 dispatch 视图
- UI 层的 agent dispatch preview
- JSON task pack 的人工友好镜像

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection 的 Agent dispatch pack` | `Codex` |
| `2026-04-01` | `补充 review-checker 与 reconciliation 的 root_cause 输出要求` | `Codex` |
