# Validation Report Schema

## Purpose

这份文档定义当前分支 `Validation Report` 的结构化 schema。

目标是把 checker、MCP 回读、契约比对和人工验证的结果，统一收敛成一种稳定格式，便于 `architect` 和 `orchestrator` 消费。

它和 [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md) 是一对：

- `Agent Task Pack` 负责描述“要做什么”
- `Validation Report` 负责描述“做出来以后是否符合要求”

## Design Goals

- 让不同来源的验证结果能汇总到同一份报告
- 让偏差能准确回连到任务、契约或具体对象
- 让 `architect` 可以直接据此生成修正任务
- 让 `orchestrator` 可以据此判断是否进入下一阶段

## Required Top-Level Fields

| Field | Type | Required | Purpose |
|------|------|------|------|
| `report_id` | string | yes | 当前验证报告唯一标识 |
| `feature` | string | yes | 对应玩法或系统名 |
| `phase` | string | yes | 对应阶段，如 `phase1` |
| `simulation_module_id` | string | yes | 当前仿真模块唯一标识 |
| `module_type` | string | yes | 模块类型，如 `gameplay / ui / unity_network / art_pipeline` |
| `rule_focus` | string[] | yes | 当前模块重点命中的 `rule_id` 列表 |
| `workflow_mode` | string | yes | 工作流模式，固定为 `master_planned` |
| `reusable_pattern_output` | string[] | yes | 本模块沉淀出的可复用模式标识 |
| `source_contract` | string | yes | 对应契约文档路径 |
| `source_task_pack` | string | yes | 对应任务包或任务包样例路径 |
| `first_pass_rule_result` | FirstPassRuleResult | yes | 首次生成的规则命中结果 |
| `repeat_violation_from_previous_modules` | string[] | yes | 与前序模块重复出现的 `rule_id` 列表 |
| `summary` | Summary | yes | 汇总结果 |
| `checks` | CheckResult[] | yes | 验证项列表 |
| `deviations` | Deviation[] | yes | 偏差列表 |
| `recommended_actions` | ActionItem[] | yes | 建议修正动作 |
| `root_cause` | RootCauseSummary | recommended | `review-checker` 对当前主要根因层级的判断 |

## FirstPassRuleResult

| Field | Type | Required | Purpose |
|------|------|------|------|
| `status` | string | yes | `pass / partial / fail` |
| `notes` | string[] | no | 首次生成命中情况说明 |

## Summary

| Field | Type | Required | Purpose |
|------|------|------|------|
| `status` | string | yes | `pass / concerns / fail` |
| `blocking_count` | number | yes | 阻断问题数量 |
| `non_blocking_count` | number | yes | 非阻断问题数量 |
| `passed_count` | number | yes | 通过项数量 |
| `notes` | string[] | no | 汇总备注 |

## RootCauseSummary

| Field | Type | Required | Purpose |
|------|------|------|------|
| `level` | string | yes | `framework_init / unity_config / register_ioc / business_logic / mixed / unknown` |
| `judgement` | string | yes | 当前主要根因判断 |
| `preconditions_checked` | string[] | no | 已核对的关键前提 |
| `why_not_lower_level` | string[] | no | 为什么不先判定为更下游的 symptom |

## CheckResult

| Field | Type | Required | Purpose |
|------|------|------|------|
| `check_id` | string | yes | 验证项唯一标识 |
| `kind` | string | yes | `checker / mcp_readback / manual / contract_diff` |
| `target` | string | yes | 验证目标，如文件、对象、规则或契约条目 |
| `status` | string | yes | `pass / warn / fail / skipped` |
| `blocking` | boolean | yes | 是否阻断 |
| `evidence` | string[] | no | 关键证据或摘要 |
| `violated_rules` | string[] | yes | 命中的 `rule_id`，例如 `DVR-RULE-IOC-001`，无命中时填空数组 |
| `related_task_ids` | string[] | no | 相关任务 ID |
| `related_contract_sections` | string[] | no | 相关契约章节或条目 |

## Deviation

| Field | Type | Required | Purpose |
|------|------|------|------|
| `deviation_id` | string | yes | 偏差唯一标识 |
| `severity` | string | yes | `low / medium / high` |
| `kind` | string | yes | `missing / mismatch / drift / unexpected / validation_gap` |
| `description` | string | yes | 偏差说明 |
| `source` | string | yes | 偏差来源，如 checker、MCP 或人工验证 |
| `root_cause_level` | string | yes | 偏差主要归属层级，推荐与 `RootCauseSummary.level` 对齐 |
| `violated_rules` | string[] | yes | 该偏差直接违反的 `rule_id`，无命中时填空数组 |
| `related_task_ids` | string[] | no | 对应任务 ID |
| `related_targets` | string[] | no | 对应文件、对象或资源 |
| `blocking` | boolean | yes | 是否阻断 |

## ActionItem

| Field | Type | Required | Purpose |
|------|------|------|------|
| `action_id` | string | yes | 修正动作唯一标识 |
| `owner_role` | string | yes | 建议负责角色 |
| `goal` | string | yes | 修正目标 |
| `addresses` | string[] | yes | 关联的 `deviation_id` |
| `priority` | string | yes | `p0 / p1 / p2` |
| `blocking` | boolean | yes | 是否为阻断修正 |

## Naming Rules

- `report_id` 应包含 feature 名和 phase
- `check_id` 应采用 `feature.source.target` 形式
- `deviation_id` 应采用 `feature.dev.xxx` 形式
- `action_id` 应采用 `feature.fix.xxx` 形式

## Validation Rules For The Schema Itself

一个合格的验证报告至少要满足：

1. 必须有 top-level `summary`
2. `checks` 不能为空
3. 每个 `fail` 或阻断 `warn` 都应能在 `deviations` 中找到映射
4. 每个阻断性 `deviation` 都应至少有一个 `recommended_actions`
5. `source_contract` 和 `source_task_pack` 必须可追溯
6. top-level 已包含 `simulation_module_id`、`module_type`、`rule_focus`、`workflow_mode`、`reusable_pattern_output`
7. top-level 已包含 `first_pass_rule_result` 与 `repeat_violation_from_previous_modules`
8. `checks[].violated_rules` 为必填字段（可为空数组）
9. `deviations[].root_cause_level` 与 `deviations[].violated_rules` 为必填字段

如果是调试类问题，推荐进一步满足：

10. `root_cause.level` 已给出
11. 已区分“症状”与“根因层级”
12. 修正动作按根因优先，而不是按 symptom 优先

## Examples

schema 文档本身只保留通用结构，不内嵌具体玩法样例。

当前参考样例：

- [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json)
- [docs/examples/coin-collection-runtime-framework-init-validation-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-runtime-framework-init-validation-example.json)
- [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)
- [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## Recommended Next Step

下一步最自然的是：

- 让 checker 和 Unity MCP 回读结果逐步向本 schema 靠拢

这样验证侧输出就能直接被 `architect` 和 `orchestrator` 转成下一轮任务。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Validation Report schema` | `Codex` |
| `2026-04-03` | `新增模块化仿真必填字段与 first_pass_rule_result；强化 violated_rules/root_cause_level 必填约束` | `Codex` |
