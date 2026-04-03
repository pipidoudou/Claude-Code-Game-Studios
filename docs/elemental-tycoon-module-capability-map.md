# Elemental Tycoon Module Capability Map

## Purpose

这份文档定义旗舰样本在“模块化仿真执行”模式下的能力覆盖地图。

目标：

- 明确模块边界，而不是按剧情线扩内容
- 确保每轮覆盖不同开发类型和规范风险
- 作为 Stage A 的统一上游输入之一

## Global Rules

- 每个 round 只执行一个模块
- 模块必须有独立 `simulation_module_id`
- 模块必须声明 `module_type` 和 `rule_focus`
- 所有模块都在 `workflow_mode = master_planned` 下执行
- 不修改 SDK 和框架源码

## Module Matrix

| simulation_module_id | Module Name | module_type | Primary Goal | Core Roles | Required Rule Focus |
|------|------|------|------|------|------|
| `module.resource_collection.v1` | 资源采集 | `gameplay` | 从交互触发到资源变更形成可验证闭环 | `lua-programmer`, `unity-configurer`, `review-checker`, `qa-tester` | `DVR-RULE-EVENT-001`, `DVR-RULE-EVENT-002`, `DVR-RULE-RUNTIME-008`, `DVR-RULE-SCENE-001` |
| `module.base_upgrade.v1` | 基地升级 | `gameplay` | 升级条件、状态变更、反馈一致 | `game-designer`, `architect`, `lua-programmer`, `ui-art` | `DVR-RULE-LIFECYCLE-001`, `DVR-RULE-EVENT-001`, `DVR-RULE-UI-001` |
| `module.pickup_throw_attack.v1` | 拾取物体攻击 | `gameplay` | 近距交互 + Throw 路径稳定可回放 | `lua-programmer`, `unity-configurer`, `qa-tester` | `DVR-RULE-RUNTIME-003`, `DVR-RULE-RUNTIME-004`, `DVR-RULE-RUNTIME-005`, `DVR-RULE-RUNTIME-006` |
| `module.ranged_attack_feedback.v1` | 远程攻击反馈 | `gameplay` | 投射物命中、受击反馈、奖励反馈可读 | `lua-programmer`, `ui-art`, `technical-artist` | `DVR-RULE-EVENT-001`, `DVR-RULE-RUNTIME-008`, `DVR-RULE-UI-001` |
| `module.combat_entity_hit.v1` | 战斗实体受击 | `gameplay` | 区分经营对象与战斗对象，形成战斗过程感 | `game-designer`, `architect`, `lua-programmer`, `qa-tester` | `DVR-RULE-LIFECYCLE-002`, `DVR-RULE-NET-001`, `DVR-RULE-NET-002` |
| `module.zone_unlock_flow.v1` | 区域解锁推进 | `gameplay` | 解锁条件、动线、提示一致 | `game-designer`, `unity-configurer`, `ui-art` | `DVR-RULE-SCENE-001`, `DVR-RULE-UI-001`, `DVR-RULE-UI-003` |
| `module.screen_hud_compliance.v1` | 屏幕 HUD 合规 | `ui` | `Canvas + UGUI + Canvas Scaler` 合规落地 | `ui-art`, `unity-configurer`, `review-checker` | `DVR-RULE-UI-001`, `DVR-RULE-UI-002`, `DVR-RULE-UI-003` |
| `module.worldspace_readability.v1` | 世界提示可读性 | `ui` | 世界空间文本在实际场景保持可读 | `ui-art`, `technical-artist`, `qa-tester` | `DVR-RULE-SAMPLE-002`, `DVR-RULE-RUNTIME-007` |
| `module.art_placeholder_replacement.v1` | 美术占位替换 | `art_pipeline` | 占位资产替换不破坏命名和挂点约束 | `technical-artist`, `unity-configurer`, `architect` | `DVR-RULE-SCENE-001`, `DVR-RULE-MCP-REF-001`, `DVR-RULE-MCP-REF-002` |
| `module.netspawn_sync.v1` | 动态对象与网络同步 | `unity_network` | NetSpawn、Ownership、同步变量稳定 | `architect`, `lua-programmer`, `unity-configurer`, `review-checker` | `DVR-RULE-SPAWN-001`, `DVR-RULE-NET-001`, `DVR-RULE-NET-002`, `DVR-RULE-SYNC-001`, `DVR-RULE-SYNC-002` |

## Round Packaging Rule

- 每轮仅允许一个 `simulation_module_id`
- 模块轮次必须包含：
  - execution artifact
  - validation artifact
  - QA artifact
  - reconciliation artifact
- 若模块未完成四件套，不得标记为 completed

## Exit Criteria (Checklist-Based)

- 上表所有模块至少完成一次有效仿真
- 每个模块都沉淀至少一个 `reusable_pattern_output`
- 规则重复违规趋势下降

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化模块能力地图，作为模块化仿真主线的上游输入` | `Codex` |
