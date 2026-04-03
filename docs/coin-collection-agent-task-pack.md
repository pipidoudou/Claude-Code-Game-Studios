# Coin Collection Agent Task Pack

## Purpose

这份文档把 [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md) 拆成可直接派发给不同 Agent 的标准任务包。

目标不是让主控 Agent 自己写完 Coin Collection，而是让不同 Agent 在统一边界内协同完成这类小游戏。

## Source

- GDD: `/Users/tiger/Desktop/CoinCollection-GDD.md`
- Contract: [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- Sample baseline: [docs/archive/baselines/test-codex-01-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/baselines/test-codex-01-lua-unity-contract.md)

## Global Constraints

所有 Agent 共享下面约束：

- 只围绕 `Phase 1` 最小闭环工作
- 先保持 `TEST-Codex-01` 为干净样本，不引入无关业务系统
- 命名只能使用契约里已有名字
- 任何新增对象名、模块名、prefab 名，必须先回写契约
- 没有被任务包授权的文件或场景区域，不允许随意扩展

## Global Rule Pack

当前任务包默认共享下面这些 `must_follow_rules`：

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-LOADER-001`
- `DVR-RULE-LIFECYCLE-001`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`

## Task Dependency Graph

```text
T1 Contract Freeze
-> T2 Lua Scaffold Task
-> T3 Unity Scene Wiring Task
-> T4 UI Placeholder Task
-> T5 Validation Task
-> T6 Reconciliation Task
```

## T1 Contract Freeze

| Field | Value |
|------|------|
| `task_id` | `coin.t1.contract-freeze` |
| `role` | `architect` |
| `goal` | 固定 Coin Collection Phase 1 的命名、模块、场景对象和验收标准 |
| `inputs` | GDD、项目基线、Coin Collection 契约 |
| `must_produce` | 更新后的契约文档 |
| `must_not_change` | 不直接写 Lua 文件，不直接改 Unity 场景 |
| `must_follow_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-ENTRY-002` |
| `validation` | 契约中包含 Scene、Lua、UI、Validation 四块内容 |
| `validation_source_rules` | `-` |
| `handoff_to` | `lua-programmer`、`unity-configurer`、`ui-art` |

交付说明：

- 产出必须明确 `CoinCollectionManagers`、`Coin_001`、`CoinCollectionSystem`、`CoinCollectionModel`、`CoinTriggerView`、`CoinBillboardView`
- 必须写清“第一版不强制使用 NetSpawn”

## T2 Lua Scaffold Task

| Field | Value |
|------|------|
| `task_id` | `coin.t2.lua-scaffold` |
| `role` | `lua-programmer` |
| `goal` | 按契约生成 Coin Collection 的最小 Lua 脚手架 |
| `inputs` | Coin Collection 契约、现有 Lua 规范、checker 规则 |
| `must_produce` | `System / Model / Register / View / Config` 脚手架文件 |
| `must_not_change` | 不改场景对象名，不新增契约外模块 |
| `must_follow_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-ENTRY-002`、`DVR-RULE-IOC-001`、`DVR-RULE-LIFECYCLE-001`、`DVR-RULE-LIFECYCLE-002`、`DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-RUNTIME-001`、`DVR-RULE-RUNTIME-002` |
| `validation` | checker 对 Register、Base init、listener teardown 等规则通过 |
| `validation_source_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-ENTRY-002`、`DVR-RULE-IOC-001`、`DVR-RULE-LIFECYCLE-001`、`DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-RUNTIME-001`、`DVR-RULE-RUNTIME-002` |
| `handoff_to` | `review-checker`、`unity-configurer` |

必须交付的文件：

- `Assets/GamePlay/TestCodex01/Systems/CoinCollectionSystem.lua`
- `Assets/GamePlay/TestCodex01/Systems/CoinCollectionSystemRegister.lua`
- `Assets/GamePlay/TestCodex01/Model/CoinCollectionModel.lua`
- `Assets/GamePlay/TestCodex01/Views/CoinTriggerView.lua`
- `Assets/GamePlay/TestCodex01/Views/CoinBillboardView.lua`
- `Assets/GamePlay/TestCodex01/Config/CoinCollectionConfig.lua`

## T3 Unity Scene Wiring Task

| Field | Value |
|------|------|
| `task_id` | `coin.t3.unity-scene-wiring` |
| `role` | `unity-configurer` |
| `goal` | 按契约完成 Coin Collection Phase 1 的最小场景接线 |
| `inputs` | Coin Collection 契约、当前 SampleScene 基线 |
| `must_produce` | 新增场景对象、组件挂载、脚本路径绑定结果 |
| `must_not_change` | 不修改契约外命名，不扩展无关玩法对象 |
| `must_follow_rules` | `DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002`、`DVR-RULE-SAMPLE-001`、`DVR-RULE-SAMPLE-002` |
| `validation` | MCP 回读确认对象存在、脚本已挂、Collider 为 Trigger |
| `validation_source_rules` | `DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002`、`DVR-RULE-SAMPLE-001`、`DVR-RULE-SAMPLE-002` |
| `handoff_to` | `unity-inspector`、`review-checker` |

必须交付的场景结果：

- `CoinCollectionManagers` 已存在
- `CoinCollectionManagers` 挂 `DouyinScript`
- 脚本路径指向 `TestCodex01.Systems.CoinCollectionSystemRegister`
- `Coin_001` 已存在
- `Coin_001` 有 Trigger Collider
- `Coin_001` 挂 `DouyinScript`
- 脚本路径指向 `TestCodex01.Views.CoinTriggerView`

## T4 UI Placeholder Task

| Field | Value |
|------|------|
| `task_id` | `coin.t4.ui-placeholder` |
| `role` | `ui-art` |
| `goal` | 提供 Phase 1 可用的最小金币显示 UI 占位方案 |
| `inputs` | Coin Collection 契约 |
| `must_produce` | 头顶 UI 资源或占位结构方案 |
| `must_not_change` | 不擅自改系统事件命名，不引入复杂美术依赖 |
| `must_follow_rules` | `DVR-RULE-SAMPLE-002` |
| `validation` | 契约可回填 UI 名称、数据来源和绑定点 |
| `validation_source_rules` | `DVR-RULE-SAMPLE-002` |
| `handoff_to` | `lua-programmer`、`unity-configurer` |

说明：

- 第一版可以是极简文本 UI
- 重点是确定命名、挂点和数据来源，不要求完成最终美术质量

## T5 Validation Task

| Field | Value |
|------|------|
| `task_id` | `coin.t5.validation` |
| `role` | `review-checker` |
| `goal` | 检查 Lua 和 Unity 场景是否同时符合契约 |
| `inputs` | Coin Collection 契约、checker + MCP 回读 |
| `must_produce` | checker 结果、MCP 回读结果、偏差清单 |
| `must_not_change` | 不自行改需求，不自行重命名 |
| `must_follow_rules` | `DVR-RULE-IOC-001`、`DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002`、`DVR-RULE-LIFECYCLE-002`、`DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-RUNTIME-001` |
| `validation` | 输出必须同时包含“通过项”和“偏差项” |
| `validation_source_rules` | `DVR-RULE-IOC-001`、`DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002`、`DVR-RULE-LIFECYCLE-002`、`DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-RUNTIME-001` |
| `handoff_to` | `architect` |

输出至少包含：

- Lua 静态规则是否通过
- 场景对象是否齐全
- 组件挂载是否匹配契约
- 是否存在命名漂移
- 是否存在未回写契约的新对象或新模块
- 当前 symptom 更像 `framework_init / unity_config / register_ioc / business_logic` 中哪一层
- 如果出现 `GetSys / GetMol` 为 `nil`，是否已先按 [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md) 完成前提核对
- 如果已经命中规则目录，是否输出 `violated_rules`

## T6 Reconciliation Task

| Field | Value |
|------|------|
| `task_id` | `coin.t6.reconciliation` |
| `role` | `architect` |
| `goal` | 根据验证结果更新契约与下一轮任务 |
| `inputs` | T5 验证报告 |
| `must_produce` | 更新后的契约和下一轮任务包 |
| `must_not_change` | 不跳过验证结果直接宣布完成 |
| `must_follow_rules` | `DVR-RULE-IOC-001`、`DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002` |
| `validation` | 契约、任务包、偏差修复方向三者一致 |
| `validation_source_rules` | `DVR-RULE-IOC-001`、`DVR-RULE-LOADER-001`、`DVR-RULE-LOADER-002` |
| `handoff_to` | `orchestrator` |

reconciliation 重点应继续传播：

- `source_root_cause_level`
- `source_rules`
- 后续任务的 `must_follow_rules`

## Handoff Rules

- Lua Agent 的输出默认交给 `review-checker` 和 `unity-configurer`
- Unity Agent 的输出默认交给 `unity-inspector` 和 `review-checker`
- UI Agent 的输出先回写契约，再给 Lua / Unity 消费
- 任何 Agent 发现契约缺项时，先生成“契约补丁建议”，不要私自扩写实现

## Success Definition For Phase 1

当且仅当下面条件同时满足，才算 Phase 1 完成：

- Coin Collection 契约已冻结并可回溯
- Lua 脚手架已生成且通过关键静态规则
- Unity 场景中已存在契约要求的最小对象和挂载
- 头顶 UI 占位方案已确定
- checker 和 MCP 回读没有阻断性偏差

## What The Main Orchestrator Should Do Next

主控系统后续应优先自动化下面两步：

1. 从 GDD 自动生成本任务包的初稿
2. 从验证结果自动生成“契约差异修正任务”

这样系统才能从“辅助开发”升级到“组织 Agent 自动开发”。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection Agent 任务包` | `Codex` |
| `2026-04-01` | `补充 must_follow_rules / source_rules / violated_rules 的任务派发链说明` | `Codex` |
