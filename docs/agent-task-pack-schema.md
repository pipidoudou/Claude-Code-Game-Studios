# Agent Task Pack Schema

## Purpose

这份文档定义当前分支 `Agent Task Pack` 的结构化 schema。

目标是把“给 Agent 的任务说明”从自然语言长文，收敛成稳定、可生成、可校验、可被后续流程消费的数据结构。

这份 schema 不要求一开始就完全 JSON 化执行，但要求所有任务包都能无损映射到这个结构。

## Design Goals

- 让不同 Agent 接收统一结构
- 让 `orchestrator` 可以稳定派发
- 让 `architect` 可以检查任务是否越过契约边界
- 让 `review-checker` 和 `unity-inspector` 能把结果回连到具体任务

## Required Top-Level Fields

| Field | Type | Required | Purpose |
|------|------|------|------|
| `pack_id` | string | yes | 当前任务包唯一标识 |
| `feature` | string | yes | 对应玩法或系统名 |
| `phase` | string | yes | 当前阶段，如 `phase1` |
| `simulation_module_id` | string | yes | 当前仿真模块唯一标识 |
| `module_type` | string | yes | 模块类型，如 `gameplay / ui / unity_network / art_pipeline` |
| `rule_focus` | string[] | yes | 当前模块重点命中的 `rule_id` 列表 |
| `workflow_mode` | string | yes | 工作流模式，固定为 `master_planned` |
| `reusable_pattern_output` | string[] | yes | 本模块预期沉淀的可复用模式标识 |
| `source_gdd` | string | no | 对应需求或 GDD 路径 |
| `source_contract` | string | yes | 对应契约文档路径 |
| `unity_project_path` | string | no | 对应真实 Unity 工程路径，供 orchestrator / checker 直接跑项目 gate |
| `global_constraints` | string[] | yes | 所有任务共享约束 |
| `must_follow_rules` | string[] | no | 当前任务包全局必须遵守的 `rule_id` |
| `tasks` | Task[] | yes | 任务列表 |
| `success_definition` | string[] | yes | 当前阶段完成标准 |

## Task Object

每个任务必须满足下面结构：

| Field | Type | Required | Purpose |
|------|------|------|------|
| `task_id` | string | yes | 任务唯一标识 |
| `role` | string | yes | 执行角色 |
| `goal` | string | yes | 任务唯一目标 |
| `depends_on` | string[] | no | 依赖的前置任务 ID |
| `inputs` | InputRef[] | yes | 任务输入 |
| `must_produce` | OutputRef[] | yes | 必须交付的产物 |
| `must_not_change` | string[] | yes | 禁改边界 |
| `must_follow_rules` | string[] | no | 该任务必须显式遵守的 `rule_id` |
| `simulation_module_id` | string | no | 任务级模块标识，默认继承 top-level |
| `module_type` | string | no | 任务级模块类型，默认继承 top-level |
| `rule_focus` | string[] | no | 任务级重点规则，默认继承 top-level |
| `workflow_mode` | string | no | 任务级工作流模式，默认继承 top-level |
| `reusable_pattern_output` | string[] | no | 任务级模式沉淀输出 |
| `validation` | ValidationRef[] | yes | 完成判定方式 |
| `handoff_to` | string[] | yes | 下一跳角色或任务 |
| `status` | string | no | `pending / in_progress / done / blocked` |
| `notes` | string[] | no | 补充说明 |

## InputRef

| Field | Type | Required | Purpose |
|------|------|------|------|
| `kind` | string | yes | `doc / file / scene / asset / report / rule` |
| `ref` | string | yes | 路径、对象名或报告标识 |
| `purpose` | string | yes | 为什么需要它 |

## OutputRef

| Field | Type | Required | Purpose |
|------|------|------|------|
| `kind` | string | yes | `doc / file / scene_change / asset / report` |
| `ref` | string | yes | 输出对象标识 |
| `required` | boolean | yes | 是否强制要求产出 |

## ValidationRef

| Field | Type | Required | Purpose |
|------|------|------|------|
| `kind` | string | yes | `checker / mcp_readback / manual / contract_diff` |
| `rule` | string | yes | 验证规则或目标 |
| `source_rules` | string[] | no | 当前验证重点关联的 `rule_id` |
| `blocking` | boolean | yes | 失败是否阻断 |

## Naming Rules

- `pack_id` 应包含 feature 名和 phase
- `task_id` 应采用 `feature.stage.action` 形式
- `role` 只能使用当前分支认可的角色名
- `ref` 尽量使用稳定路径或稳定对象名，不要用临时描述

## Examples

schema 文档本身只保留通用结构，不内嵌具体游戏样例。

具体样例应放在独立文件中，避免通用层被某一个玩法污染。

当前参考样例：

- [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json)
- [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)

## Validation Rules For The Schema Itself

一个合格的任务包至少要满足：

1. 每个任务都有唯一 `task_id`
2. 每个任务都有明确 `role`
3. 每个任务都有清晰的 `must_not_change`
4. 每个任务都有至少一种验证方式
5. 至少有一个 top-level `success_definition`
6. 所有依赖的 `task_id` 都真实存在
7. top-level 已包含 `simulation_module_id`、`module_type`、`rule_focus`、`workflow_mode`、`reusable_pattern_output`
8. `workflow_mode` 为 `master_planned`

如果任务已经与规则目录对齐，推荐进一步满足：

9. top-level 或 task-level 已给出 `must_follow_rules`
10. `validation[].source_rules` 已标出重点规则来源
11. 若任务需要真实 Unity 工程验证，top-level 已给出 `unity_project_path`

## Recommended Next Step

下一步最自然的是持续补更多 feature 样例，验证这套 schema 是否能覆盖不同类型的小游戏任务包。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Agent Task Pack schema` | `Codex` |
| `2026-04-01` | `补充 must_follow_rules / source_rules，支持规则目录贯穿任务派发链` | `Codex` |
| `2026-04-03` | `新增模块化仿真必填字段（simulation_module_id/module_type/rule_focus/workflow_mode/reusable_pattern_output）` | `Codex` |
