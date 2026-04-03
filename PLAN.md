# 旗舰样本计划（替代版）：一次完整流程演练 + 多模块仿真建设

## Summary

本计划将旗舰样本目标从“推进完整游戏内容”调整为：

`训练 Agent 体系在抖音虚拟世界开发中的流程稳定性、规范前置命中能力和可复用经验沉淀能力。`

核心原则：

- 目标是让 Agent 体系更懂抖音虚拟世界开发，不是让单个样本尽快做成完整游戏
- 仍使用 `elemental-tycoon` 作为旗舰样本
- `coin-collection` 仅作为 smoke test
- 不修改 SDK 和框架源码
- 官方规范优先于实现便利

## Studio Model

维持精简核心组 10 角色，不调整角色边界：

- `orchestrator`
- `producer`
- `game-designer`
- `architect`
- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `technical-artist`
- `review-checker`
- `qa-tester`

分层协作维持不变：

1. 协调层：`orchestrator`、`producer`
2. 设计与技术决策层：`game-designer`、`architect`
3. 执行与验证层：其余 6 角色

## Planning Strategy

不再采用“每个模块都重做完整上游规划”的方式。

采用固定三段式：

### Stage A: 一次性上游定盘（只做一次）

在旗舰样本上只做一次完整流程演练，产出后续模块可复用的主输入。

必须产出：

- `game-designer`：模块能力地图（不是剧情推进图）
- `architect`：统一主契约（对象命名、Lua/Unity/UI 边界、规则映射、禁改边界）
- `producer`：统一执行序列与风险清单
- `orchestrator`：统一派发模板与 gate 节点

约束：

- 后续模块不得重复创建独立主计划
- 新模块只允许在 Stage A 工件基础上做 delta 级任务

### Stage B: 模块化仿真执行（循环）

每轮只执行 1 个“开发内容和规范关注点显著不同”的模块。

模块池不设固定上限，但应覆盖以下不同类型：

1. 资源采集
2. 基地升级
3. 拾取物体并攻击（近距交互 + 投掷）
4. 远程攻击（投射物 / 命中反馈）
5. 战斗实体与受击反馈
6. 区域解锁与动线推进
7. 屏幕 HUD（`Canvas + UGUI + Canvas Scaler`）
8. 世界空间提示可读性
9. 美术占位替换（命名 / 挂点 / 可替换边界）
10. 动态对象与网络同步（`NetSpawn / Ownership / @varSync`）

执行规则：

- 每轮只产出 delta 级任务卡与运行工件
- 每轮必须有执行、validation、QA、reconciliation 四件套
- 不允许把 round 用于重新做主路线设计

### Stage C: 体系沉淀与复用

每个模块执行完成后，必须把“高频错误 -> 正确做法”沉淀为可复用资产。

必须回灌到：

- codegen 规则入口
- task-pack 模板
- validation / reconciliation 输出模板

目标：

- 提升后续模块首次生成命中率
- 缩短重复修复链路

## Artifact Contract Updates

### Task Artifact（task-pack）新增必填字段

- `simulation_module_id`
- `module_type`
- `rule_focus`
- `workflow_mode`（固定 `master_planned`）
- `reusable_pattern_output`

### Validation Artifact（validation-report）新增必填字段

- `simulation_module_id`
- `module_type`
- `rule_focus`
- `workflow_mode`
- `reusable_pattern_output`
- `first_pass_rule_result`
- `repeat_violation_from_previous_modules`

并强化已有字段要求：

- `checks[].violated_rules` 必填（可为空数组）
- `deviations[].root_cause_level` 必填
- `deviations[].violated_rules` 必填（可为空数组）

### Reconciliation Artifact（reconciliation）新增必填字段

- `pattern_promoted`
- `pattern_scope`
- `next_module_dispatch_ready`

## Acceptance Criteria

### 主收口条件（按功能清单）

- 模块池中不同类型模块均至少完成一次有效仿真
- 每个模块均存在执行、validation、QA、reconciliation 四件套

### 主指标（规范命中 + 流程稳定）

- `project_rule_gate` 持续通过
- 每轮 `violated_rules` 与 `root_cause_level` 可追溯
- 同一 `rule_id` 重复违规趋势下降
- 任务卡关键字段完整率 100%

### Agent 体系验收

- 不以完整游戏体量作为成功标准
- 以“首次生成质量提升、修复轮次下降、规则前置命中增加”作为成功证据

## Out Of Scope

当前计划窗口明确不做：

- 追求完整商业内容规模
- 第二个大型旗舰样本
- 多人强联网经营主玩法
- 高保真终版美术链
- live-ops / 排行榜 / 社交主玩法

## Document Replacement Policy

本计划为替代版主计划，直接替换旧路线，不采用并行双路线。

优先维护文件：

- [PLAN.md](/Users/_work/code/Claude-Code-Game-Studios/PLAN.md)
- [docs/current-phase-plan.md](/Users/_work/code/Claude-Code-Game-Studios/docs/current-phase-plan.md)
- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `切换为一次完整流程演练 + 多模块仿真建设的替代版主计划` | `Codex` |
