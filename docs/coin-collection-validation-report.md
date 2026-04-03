# Coin Collection Validation Report

## Purpose

这份文档是 `Coin Collection` 的人类可读验证报告版本。

它和 [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json) 表达的是同一份示例验证结果，只是面向不同消费方：

- 本文档面向人读、审阅和讨论
- JSON 面向结构化消费

## Basic Info

| Field | Value |
|------|------|
| `report_id` | `coin-collection.phase1.validation` |
| `feature` | `Coin Collection` |
| `phase` | `phase1` |
| `source_contract` | `docs/coin-collection-lua-unity-contract.md` |
| `source_task_pack` | `docs/examples/coin-collection-task-pack-example.json` |

## Summary

| Field | Value |
|------|------|
| `status` | `concerns` |
| `blocking_count` | `0` |
| `non_blocking_count` | `3` |
| `passed_count` | `5` |

备注：

- 当前样例展示的是 `Phase 1` 早期验证形态
- 示例重点是说明报告结构，不代表真实最新执行结果

## Root Cause Summary

| Field | Value |
|------|------|
| `level` | `unity_config` |
| `judgement` | `当前样例中的主要偏差仍是场景对象和占位资源尚未落地，不是框架初始化链或业务逻辑实现错误。` |

已核对前提：

- `index.lua` 已加载 `DouyinGameplayLuaFramework.Scripts.index`
- `index.lua` 未误加载 `Register`
- 场景中存在 `DouyinWorldRoot / 游戏框架 / Plane`

为什么当前不先判定为更下游问题：

- 当前样例没有出现 `GetSys / GetMol` 为 `nil` 一类框架初始化 symptom
- 当前 warning 集中在对象未创建和 UI 占位未提交，仍主要属于场景接线与资源落地层

## Checks

### C1

| Field | Value |
|------|------|
| `check_id` | `coin.checker.index-entry` |
| `kind` | `checker` |
| `target` | `Assets/GamePlay/index.lua` |
| `status` | `pass` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t2.lua-scaffold` |

证据：

- 已加载 `DouyinGameplayLuaFramework.Scripts.index`
- 未在 `index.lua` 中误加载 `Register`

### C2

| Field | Value |
|------|------|
| `check_id` | `coin.mcp.scene-baseline` |
| `kind` | `mcp_readback` |
| `target` | `Assets/Scenes/SampleScene.unity` |
| `status` | `pass` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t3.unity-scene-wiring` |

证据：

- 场景中存在 `DouyinWorldRoot`
- 场景中存在 `游戏框架`
- 场景中存在 `Plane`

### C3

| Field | Value |
|------|------|
| `check_id` | `coin.mcp.coin-manager-object` |
| `kind` | `mcp_readback` |
| `target` | `CoinCollectionManagers` |
| `status` | `warn` |
| `blocking` | `false` |
| `violated_rules` | `DVR-RULE-SAMPLE-001` |
| `related_task_ids` | `coin.t3.unity-scene-wiring` |

证据：

- 示例阶段假设该对象尚未实际创建

### C4

| Field | Value |
|------|------|
| `check_id` | `coin.mcp.coin-trigger-object` |
| `kind` | `mcp_readback` |
| `target` | `Coin_001` |
| `status` | `warn` |
| `blocking` | `false` |
| `violated_rules` | `DVR-RULE-SAMPLE-001` |
| `related_task_ids` | `coin.t3.unity-scene-wiring` |

证据：

- 示例阶段假设该对象尚未实际创建

### C5

| Field | Value |
|------|------|
| `check_id` | `coin.contract.ui-placeholder` |
| `kind` | `contract_diff` |
| `target` | `CoinBillboard placeholder plan` |
| `status` | `warn` |
| `blocking` | `false` |
| `violated_rules` | `DVR-RULE-SAMPLE-002` |
| `related_task_ids` | `coin.t4.ui-placeholder` |

证据：

- 契约中已定义 UI 方向，但样例阶段未提交具体占位资源

### C6

| Field | Value |
|------|------|
| `check_id` | `coin.checker.task-pack-structure` |
| `kind` | `contract_diff` |
| `target` | `docs/examples/coin-collection-task-pack-example.json` |
| `status` | `pass` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t1.contract-freeze` |

证据：

- 任务包包含 `pack_id`、`tasks`、`success_definition`
- 各 task 具备 `role`、`goal`、`validation`、`handoff_to`

### C7

| Field | Value |
|------|------|
| `check_id` | `coin.manual.runtime-loop` |
| `kind` | `manual` |
| `target` | `玩家进入触发区 -> 金币+1 -> UI刷新` |
| `status` | `skipped` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t5.validation` |

证据：

- 当前示例未进入真实运行时调试阶段

### C8

| Field | Value |
|------|------|
| `check_id` | `coin.checker.lua-skeleton` |
| `kind` | `checker` |
| `target` | `Coin Collection Lua scaffold files` |
| `status` | `pass` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t2.lua-scaffold` |

证据：

- 本样例仅表达通过后的目标状态

## Deviations

### D1

| Field | Value |
|------|------|
| `deviation_id` | `coin.dev.missing-manager-object` |
| `severity` | `medium` |
| `kind` | `missing` |
| `source` | `mcp_readback` |
| `root_cause_level` | `unity_config` |
| `violated_rules` | `DVR-RULE-SAMPLE-001` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t3.unity-scene-wiring` |

说明：

- `CoinCollectionManagers` 尚未在场景中创建或未被验证读到

### D2

| Field | Value |
|------|------|
| `deviation_id` | `coin.dev.missing-coin-object` |
| `severity` | `medium` |
| `kind` | `missing` |
| `source` | `mcp_readback` |
| `root_cause_level` | `unity_config` |
| `violated_rules` | `DVR-RULE-SAMPLE-001` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t3.unity-scene-wiring` |

说明：

- `Coin_001` 尚未在场景中创建或未被验证读到

### D3

| Field | Value |
|------|------|
| `deviation_id` | `coin.dev.ui-placeholder-gap` |
| `severity` | `low` |
| `kind` | `validation_gap` |
| `source` | `contract_diff` |
| `root_cause_level` | `unity_config` |
| `violated_rules` | `DVR-RULE-SAMPLE-002` |
| `blocking` | `false` |
| `related_task_ids` | `coin.t4.ui-placeholder` |

说明：

- UI 占位方案已有契约方向，但尚无具体资源或结构化提交

## Recommended Actions

### A1

| Field | Value |
|------|------|
| `action_id` | `coin.fix.create-manager-object` |
| `owner_role` | `unity-configurer` |
| `priority` | `p1` |
| `blocking` | `false` |
| `addresses` | `coin.dev.missing-manager-object` |

目标：

- 在 `SampleScene` 中创建 `CoinCollectionManagers` 并按契约挂载脚本

### A2

| Field | Value |
|------|------|
| `action_id` | `coin.fix.create-coin-object` |
| `owner_role` | `unity-configurer` |
| `priority` | `p1` |
| `blocking` | `false` |
| `addresses` | `coin.dev.missing-coin-object` |

目标：

- 在 `SampleScene` 中创建 `Coin_001` 并配置 `Trigger Collider` 与 `DouyinScript`

### A3

| Field | Value |
|------|------|
| `action_id` | `coin.fix.define-ui-placeholder` |
| `owner_role` | `ui-art` |
| `priority` | `p2` |
| `blocking` | `false` |
| `addresses` | `coin.dev.ui-placeholder-gap` |

目标：

- 补一份 `CoinBillboard` 的最小占位方案并回写契约

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection 文档版验证报告` | `Codex` |
