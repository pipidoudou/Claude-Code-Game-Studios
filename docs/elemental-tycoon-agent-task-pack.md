# Elemental Tycoon Agent Task Pack

## Purpose

这份文档把 [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md) 拆成可直接派发给精简核心组工作室的标准任务包。

目标不是让主控一次性吞掉旗舰样本，而是让：

- `producer`
- `game-designer`
- `architect`
- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `technical-artist`
- `review-checker`
- `qa-tester`
- `orchestrator`

围绕同一轮工件协同推进。

## Source

- GDD: [design/gdd/elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md)
- Contract: [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md)

## Global Constraints

- 只围绕 Round 01 的首条完整玩家主路径工作
- 不为了“看起来完整”而提前扩大量内容
- 所有新命名必须先回写 contract
- `coin-collection` 只用作 smoke test，不作为旗舰样本设计参照上限
- 不修改抖音虚拟世界 SDK 或框架源码

## Global Rule Pack

当前任务包默认共享下面这些 `must_follow_rules`：

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-IOC-001`
- `DVR-RULE-LOADER-001`
- `DVR-RULE-LIFECYCLE-001`
- `DVR-RULE-LIFECYCLE-002`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-EVENT-003`
- `DVR-RULE-EVENT-004`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`
- `DVR-RULE-SCENE-001`
- `DVR-RULE-REGISTER-001`
- `DVR-RULE-RUNTIME-002`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-008`
- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`

如果任务涉及自动触碰类 prefab / scene 接线 / collider 调试，还应额外前置：

- `DVR-RULE-RUNTIME-003`
- `DVR-RULE-RUNTIME-004`
- `DVR-RULE-RUNTIME-005`
- `DVR-RULE-RUNTIME-006`
- `DVR-RULE-RUNTIME-009`
- `DVR-RULE-MCP-REF-001`
- `DVR-RULE-MCP-REF-002`
- `DVR-RULE-MCP-PARAM-001`
- `DVR-RULE-MCP-PARAM-002`
- `DVR-RULE-MCP-MODIFY-001`
- `DVR-RULE-MCP-MODIFY-002`

## Task Dependency Graph

```text
T1 Producer Scope Frame
-> T2 Design Foundation
-> T3 Contract Freeze
-> T4 Economy + Building Lua
-> T5 Unity Scene Wiring
-> T6 HUD + World-Space UI
-> T7 Placeholder Art Pass
-> T8 Validation
-> T9 QA Playtest
-> T10 Reconciliation
```

## T1 Producer Scope Frame

| Field | Value |
|------|------|
| `task_id` | `et.r1.scope-frame` |
| `role` | `producer` |
| `goal` | 固定旗舰样本 Round 01 的阶段目标、scope 边界、风险和 handoff 顺序 |
| `inputs` | GDD、contract、当前路线图 |
| `must_produce` | 轮次目标、风险清单、handoff 节奏说明 |
| `must_not_change` | 不改玩法规则、不改 Lua 模块命名、不改场景接线 |
| `must_follow_rules` | `DVR-RULE-SCENE-001` |
| `validation` | round 目标、非目标、风险 owner、handoff_to 四者明确一致 |
| `validation_source_rules` | `-` |
| `handoff_to` | `game-designer`、`architect`、`orchestrator` |

## T2 Design Foundation

| Field | Value |
|------|------|
| `task_id` | `et.r1.design-foundation` |
| `role` | `game-designer` |
| `goal` | 固定首轮经营 + 建造 + 轻战斗的玩家主路径和系统边界 |
| `inputs` | GDD、producer scope frame |
| `must_produce` | 设计章节补充、系统依赖、玩家路径说明 |
| `must_not_change` | 不擅自扩多人社交主玩法、不直接拍板技术结构 |
| `must_follow_rules` | `DVR-RULE-LIFECYCLE-001` |
| `validation` | 主路径、非目标、经济/战斗关系、体验目标清晰 |
| `validation_source_rules` | `-` |
| `handoff_to` | `architect`、`producer` |

## T3 Contract Freeze

| Field | Value |
|------|------|
| `task_id` | `et.r1.contract-freeze` |
| `role` | `architect` |
| `goal` | 固定 Round 01 的 Lua、Unity、UI、验证边界 |
| `inputs` | GDD、contract、设计 foundation |
| `must_produce` | 更新后的 contract、对象与模块命名、跨域边界说明 |
| `must_not_change` | 不直接写 Lua 文件、不直接改 Unity 场景 |
| `must_follow_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-ENTRY-002`、`DVR-RULE-SCENE-001` |
| `validation` | contract 中包含 Scene、Lua、UI、Battle、Validation 五块内容 |
| `validation_source_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-SCENE-001` |
| `handoff_to` | `lua-programmer`、`unity-configurer`、`ui-art`、`technical-artist` |

## T4 Economy + Building Lua

| Field | Value |
|------|------|
| `task_id` | `et.r1.economy-building-lua` |
| `role` | `lua-programmer` |
| `goal` | 实现首轮经济、建造、升级、战斗奖励回流的 Lua 主循环 |
| `inputs` | contract、checker 规则、task pack |
| `must_produce` | `Config / Model / System / Register / View` 最小 Lua 模块 |
| `must_not_change` | 不改契约外对象名、不改场景结构、不补 SDK fallback |
| `must_follow_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-ENTRY-002`、`DVR-RULE-IOC-001`、`DVR-RULE-LIFECYCLE-001`、`DVR-RULE-LIFECYCLE-002`、`DVR-RULE-REGISTER-001`、`DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-EVENT-003`、`DVR-RULE-EVENT-004`、`DVR-RULE-NET-001`、`DVR-RULE-NET-002`、`DVR-RULE-SYNC-001`、`DVR-RULE-SYNC-002`、`DVR-RULE-RUNTIME-002`、`DVR-RULE-RUNTIME-007`、`DVR-RULE-RUNTIME-008` |
| `validation` | checker 对入口、Register、事件监听、网络时序、本地 Actor 初始化和最小调试日志风险通过 |
| `validation_source_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-REGISTER-001`、`DVR-RULE-EVENT-001`、`DVR-RULE-NET-002`、`DVR-RULE-RUNTIME-008` |
| `handoff_to` | `review-checker`、`unity-configurer` |

## T5 Unity Scene Wiring

| Field | Value |
|------|------|
| `task_id` | `et.r1.unity-scene-wiring` |
| `role` | `unity-configurer` |
| `goal` | 搭建基地、建造位、战斗入口、HUDRoot 和关键脚本接线 |
| `inputs` | contract、target scene、MCP 回读 |
| `must_produce` | 场景对象、脚本挂载、组件配置、回读结果 |
| `must_not_change` | 不新增契约外大型系统、不篡改 Lua 模块命名 |
| `must_follow_rules` | `DVR-RULE-LOADER-001`、`DVR-RULE-SCENE-001`、`DVR-RULE-SPAWN-001`、`DVR-RULE-MCP-REF-001`、`DVR-RULE-MCP-REF-002`、`DVR-RULE-MCP-PARAM-001`、`DVR-RULE-MCP-PARAM-002`、`DVR-RULE-MCP-MODIFY-001`、`DVR-RULE-MCP-MODIFY-002`、`DVR-RULE-RUNTIME-003`、`DVR-RULE-RUNTIME-004`、`DVR-RULE-RUNTIME-005`、`DVR-RULE-RUNTIME-006`、`DVR-RULE-RUNTIME-007`、`DVR-RULE-RUNTIME-009`、`DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `validation` | MCP 回读确认场景对象、脚本、战斗入口存在；屏幕 HUD 使用 `Canvas + UGUI`、带 `Canvas Scaler`、锚点/层级符合 UI contract；交互 prefab 壳符合 contract |
| `validation_source_rules` | `DVR-RULE-LOADER-001`、`DVR-RULE-SCENE-001`、`DVR-RULE-SPAWN-001`、`DVR-RULE-RUNTIME-005`、`DVR-RULE-RUNTIME-006`、`DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `handoff_to` | `review-checker`、`qa-tester` |

## T5A Interaction Wiring

| Field | Value |
|------|------|
| `task_id` | `et.r1.interaction-wiring` |
| `role` | `unity-configurer` |
| `goal` | 为首个建造位和首个战斗入口补齐交互前提 |
| `inputs` | contract、scene wiring 结果、MCP 回读 |
| `must_produce` | 场景对象、脚本挂载、组件配置、回读结果 |
| `must_not_change` | 不新增第二条资源链、不改 contract 外对象名 |
| `must_follow_rules` | `DVR-RULE-SCENE-001`、`DVR-RULE-SPAWN-001`、`DVR-RULE-MCP-REF-001`、`DVR-RULE-MCP-REF-002`、`DVR-RULE-MCP-PARAM-001`、`DVR-RULE-MCP-PARAM-002`、`DVR-RULE-RUNTIME-003`、`DVR-RULE-RUNTIME-004`、`DVR-RULE-RUNTIME-005`、`DVR-RULE-RUNTIME-006`、`DVR-RULE-RUNTIME-007`、`DVR-RULE-RUNTIME-009` |
| `validation` | MCP 回读可确认 `ET_PrimaryExtractorPad` 与 `ET_BattleGate_Alpha` 已具备可交互前提，且壳结构符合交互 contract |
| `validation_source_rules` | `DVR-RULE-SCENE-001`、`DVR-RULE-RUNTIME-005`、`DVR-RULE-RUNTIME-006` |
| `handoff_to` | `lua-programmer`、`review-checker`、`qa-tester` |

## T5B Interaction Lua

| Field | Value |
|------|------|
| `task_id` | `et.r1.interaction-lua` |
| `role` | `lua-programmer` |
| `goal` | 实现首个建造位和首个战斗入口的交互逻辑，使主路径从看到对象推进到触发状态变化 |
| `inputs` | contract、interaction wiring 结果、现有 BuildPadSystem / BattleLoopSystem |
| `must_produce` | 最小 Lua 模块与交互实现 |
| `must_not_change` | 不扩展第二战斗区、不引入 contract 外新系统 |
| `must_follow_rules` | `DVR-RULE-EVENT-001`、`DVR-RULE-EVENT-002`、`DVR-RULE-EVENT-003`、`DVR-RULE-EVENT-004`、`DVR-RULE-NET-001`、`DVR-RULE-NET-002`、`DVR-RULE-LIFECYCLE-002`、`DVR-RULE-RUNTIME-002`、`DVR-RULE-RUNTIME-007`、`DVR-RULE-RUNTIME-008` |
| `validation` | 玩家触碰后能触发建造状态变化、战斗入口状态变化或奖励反馈，且关键链路具备最小调试日志 |
| `validation_source_rules` | `DVR-RULE-EVENT-001`、`DVR-RULE-NET-002`、`DVR-RULE-RUNTIME-008` |
| `handoff_to` | `review-checker`、`qa-tester` |

## T6 HUD + World-Space UI

| Field | Value |
|------|------|
| `task_id` | `et.r1.ui-hud` |
| `role` | `ui-art` |
| `goal` | 为旗舰样本提供最小可读 HUD 与世界空间 UI 结构 |
| `inputs` | contract、GDD、设计 foundation |
| `must_produce` | HUD 结构说明、世界空间 UI 方案、命名与数据映射 |
| `must_not_change` | 不自行改经济规则、不引入重美术依赖 |
| `must_follow_rules` | `DVR-RULE-EVENT-001`、`DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `validation` | HUD 字段、建造提示、战斗提示、奖励提示都有明确来源和绑定点；屏幕 HUD 明确使用 `Canvas + UGUI`，带 `Canvas Scaler`，并声明锚点、安全区和官方 UI 避让策略 |
| `validation_source_rules` | `DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `handoff_to` | `unity-configurer`、`technical-artist`、`review-checker` |

## T7 Placeholder Art Pass

| Field | Value |
|------|------|
| `task_id` | `et.r1.placeholder-art-pass` |
| `role` | `technical-artist` |
| `goal` | 提供基地、采集器、战斗入口、奖励反馈的 AI 占位资产和反馈策略 |
| `inputs` | contract、UI 结构、场景对象清单 |
| `must_produce` | 占位资源命名方案、反馈效果建议、替换边界 |
| `must_not_change` | 不改玩法逻辑、不改 contract 外命名 |
| `must_follow_rules` | `DVR-RULE-SCENE-001` |
| `validation` | 占位资源与对象命名、挂点、替换策略可被后续 Unity 流程消费 |
| `validation_source_rules` | `-` |
| `handoff_to` | `unity-configurer`、`qa-tester` |

## T8 Validation

| Field | Value |
|------|------|
| `task_id` | `et.r1.validation` |
| `role` | `review-checker` |
| `goal` | 汇总规则、场景、功能和主路径偏差，生成首轮 validation report |
| `inputs` | contract、checker、MCP 回读、任务产物 |
| `must_produce` | validation report、deviations、recommended actions、root_cause |
| `must_not_change` | 不自行改需求、不直接修实现 |
| `must_follow_rules` | `DVR-RULE-ENTRY-001`、`DVR-RULE-LOADER-001`、`DVR-RULE-NET-001`、`DVR-RULE-NET-002`、`DVR-RULE-SCENE-001`、`DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `validation` | 输出必须包含通过项、偏差项、root_cause.level、violated_rules；若存在 HUD / 提示 / 面板类 UI，必须显式判断 `Canvas + UGUI`、适配和层级避让是否满足 |
| `validation_source_rules` | `DVR-RULE-LOADER-001`、`DVR-RULE-NET-002`、`DVR-RULE-SCENE-001`、`DVR-RULE-UI-001`、`DVR-RULE-UI-002`、`DVR-RULE-UI-003` |
| `handoff_to` | `qa-tester`、`producer`、`orchestrator` |

## T9 QA Playtest

| Field | Value |
|------|------|
| `task_id` | `et.r1.qa-playtest` |
| `role` | `qa-tester` |
| `goal` | 按完整玩家主路径输出首轮 playtest / regression 结果 |
| `inputs` | GDD、contract、validation report、playable build 说明 |
| `must_produce` | playtest report、回归矩阵、top blockers |
| `must_not_change` | 不修 bug、不重定义需求 |
| `must_follow_rules` | `DVR-RULE-SCENE-001` |
| `validation` | 报告必须回答 onboarding、经济、建造、战斗、奖励回流、UI 可读性、实体交互是否生效七类问题 |
| `validation_source_rules` | `-` |
| `handoff_to` | `producer`、`orchestrator`、`architect` |

## T10 Reconciliation

| Field | Value |
|------|------|
| `task_id` | `et.r1.reconciliation` |
| `role` | `orchestrator` |
| `goal` | 基于 validation 与 QA 生成下一轮 follow-up tasks，并保持 scope 稳定 |
| `inputs` | validation report、QA report、producer blocker list |
| `must_produce` | reconciliation decision、follow-up tasks、source_rules |
| `must_not_change` | 不跳过验证结果直接宣布完成、不擅自扩大玩法范围 |
| `must_follow_rules` | `DVR-RULE-NET-001`、`DVR-RULE-NET-002`、`DVR-RULE-SCENE-001` |
| `validation` | decision、source_root_cause_level、source_rules、must_follow_rules 传播一致 |
| `validation_source_rules` | `DVR-RULE-NET-002`、`DVR-RULE-SCENE-001` |
| `handoff_to` | `producer`、`architect`、`lua-programmer`、`unity-configurer` |

## Success Definition For Round 01

当且仅当下面条件同时满足，才算旗舰样本 Round 01 完成：

- GDD 与 contract 已冻结到可执行层级
- `producer` 已明确 Round 01 的 scope 和 blocker 管理方式
- 经济、建造、战斗、UI 的首轮任务都已派发结构化落地
- validation report 已形成 `root_cause + violated_rules`
- QA 已形成主路径 playtest 结论
- reconciliation 已能为 Round 02 生成 follow-up tasks
