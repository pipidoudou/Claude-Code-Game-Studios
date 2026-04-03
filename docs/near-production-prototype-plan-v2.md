# Near-Production-Prototype Plan V2（替代定义）

## Purpose

这份文档保留原文件路径，但主计划语义已替换为：

`一次完整流程演练 + 多模块仿真建设`

它不再用于“把旗舰样本内容线性推进到接近完整游戏”，而用于：

- 训练 Agent 体系在不同开发类型中的协作能力
- 把抖音虚拟世界官方规范前置到生成与派发环节
- 用模块轮次快速积累可复用正确模式

## Product Goal (Reframed)

后续要达到的不是完整产品内容，而是：

`一个可持续、可复用、可验证的 Agent 游戏开发系统，能够在不同模块下稳定产出符合抖音虚拟世界规范的结果。`

## Master Planning Rule

从本文件开始，规划分两层：

### Layer 1: One-Time Master Planning

只做一次完整上游定盘，产出：

- 模块能力地图
- 统一主契约
- 统一执行序列与风险清单
- 统一派发模板和 gate 节点

### Layer 2: Module Simulation Rounds

后续每个 round 只执行一个模块，不重做主计划。

- round 仅处理 delta 任务
- round 必须产出执行、validation、QA、reconciliation 四件套
- round 不能承担主路线改写

## Stage Structure

### Stage A: Master Planning Freeze (one-time)

目标：

- 形成后续全部模块共用输入

必须完成：

- 模块能力地图冻结
- 统一主契约冻结
- 统一风险和执行序列冻结
- 统一 gate 与派发模板冻结

退出标准：

- 后续模块可直接派发，无需重复做大设计

### Stage B: Module Simulation Execution (iterative)

目标：

- 在不同开发类型中验证 Agent 流程与规范前置命中

模块池（示例）：

1. 资源采集
2. 基地升级
3. 拾取物体并攻击
4. 远程攻击
5. 战斗实体与受击反馈
6. 区域解锁与动线推进
7. 屏幕 HUD 合规实现
8. 世界空间提示可读性
9. 美术占位替换
10. 动态对象与网络同步

执行约束：

- 每轮只选 1 个开发类型显著不同的模块
- 每轮四件套必须齐全
- 不允许“单对象摆放 round”冒充模块仿真

退出标准：

- 不同开发类型模块持续覆盖
- 规则命中和流程稳定指标持续达标

### Stage C: Pattern Promotion And Reuse

目标：

- 将每轮结果沉淀为可复用模板

必须完成：

- 高频错误与正确做法成对沉淀
- 规则命中经验回灌到 codegen/task-pack/validation
- reconciliation 明确记录模式是否已提升

退出标准：

- 后续模块首次生成质量可观测提升
- 重复违规趋势下降

## Artifact Requirements (Mandatory)

### Task-Pack

必须包含：

- `simulation_module_id`
- `module_type`
- `rule_focus`
- `workflow_mode = master_planned`
- `reusable_pattern_output`

### Validation-Report

必须包含：

- `simulation_module_id`
- `module_type`
- `rule_focus`
- `workflow_mode`
- `reusable_pattern_output`
- `first_pass_rule_result`
- `repeat_violation_from_previous_modules`

并要求：

- `checks[].violated_rules` 为必填字段
- `deviations[].root_cause_level` 为必填字段
- `deviations[].violated_rules` 为必填字段

### Reconciliation

必须包含：

- `pattern_promoted`
- `pattern_scope`
- `next_module_dispatch_ready`

## Success Matrix

### Primary Exit (功能清单收口)

- 不同类型模块均完成有效仿真
- 每个模块均具备执行、validation、QA、reconciliation 四件套

### Primary KPIs (规范命中 + 流程稳定)

- `project_rule_gate` 持续通过
- `violated_rules` 与 `root_cause_level` 持续可追溯
- 重复违规不横向扩散并呈下降趋势
- 任务字段完整率达到 100%

### System KPI (Agent Capability)

- 首次生成质量提升
- 修复轮次缩短
- 规则前置命中率增加

## Explicit Non-Goals

本计划窗口不追求：

- 完整游戏内容体量
- 第二个大型旗舰样本
- 多人强联网主玩法
- 终版高保真美术
- live-ops / 社交系统

## Change Control

允许改主计划的触发条件仅两类：

1. 用户明确调整主优先级
2. validation / QA 连续两轮证明当前模块策略不可行

除此之外：

- round 级工件不得改写本主计划
- 局部实现问题只允许触发局部修正

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `将主计划重定义为一次完整流程演练 + 多模块仿真建设` | `Codex` |
