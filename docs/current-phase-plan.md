# Current Phase Plan

## Phase

`Flagship simulation transition; from full-game progression to module-driven workflow validation`

来源：

- [PLAN.md](/Users/_work/code/Claude-Code-Game-Studios/PLAN.md)
- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)

## Current Objective

当前阶段只聚焦一个目标：

`用一次完整上游流程定盘 + 多模块仿真执行，提升 Agent 体系对抖音虚拟世界开发的规范命中率与流程稳定性。`

这里的“成功”不再是尽快推进完整游戏体量，而是：

- 流程能稳定推进
- 规范在首次生成就被命中
- 错误经验能持续沉淀并复用

## Current Baseline

当前已具备：

- `elemental-tycoon` 作为旗舰样本
- `coin-collection` 作为 smoke test
- 分层规则体系（`P0 / role packs / rule catalog / codegen playbook`）
- 运行态工件链（task-pack / validation / QA / reconciliation / status / run-log）
- 已完成多轮 round 运行，具备可回放经验库

## Phase Deliverables

本阶段必须完成以下 4 项：

1. 一次性上游定盘工件
- 模块能力地图
- 统一主契约
- 统一执行序列与风险清单
- 统一派发模板与 gate 节点

2. 模块化仿真执行机制
- 每轮 1 个模块
- 只做 delta 任务
- 每轮固定四件套：执行 / validation / QA / reconciliation

3. 工件字段升级
- task-pack 与 validation 新增模块化仿真字段
- reconciliation 新增模式沉淀字段
- schema 与示例同步更新

4. 经验回灌机制
- 模块轮次中发现的高频问题必须回灌到 codegen/task-pack/validation 模板
- 不允许只在 run-log 留口头结论

## Phase Success Definition

当前阶段判定通过需同时满足：

1. 模块池中不同开发类型模块持续被覆盖
2. `project_rule_gate` 在模块轮次中稳定通过
3. `violated_rules` 与 `root_cause_level` 持续可追溯
4. 重复违规趋势下降
5. 关键工件字段完整率达到 100%

## Out Of Scope

当前阶段不做：

- 以完整游戏内容量为主目标的推进
- 第二个大型旗舰样本
- 多人强联网经营主玩法
- 高保真终版美术链
- live-ops / 社交系统

## Immediate Next Step

当前最直接的工作是：

1. 按模块队列执行 `round-13`（`module.screen_hud_compliance.v1`）
2. 完成首个模块轮次的 execution / validation / QA / reconciliation 四件套
3. 基于 reconciliation 决定下一模块派发，不重开主计划设计

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `切换到模块化仿真驱动的当前阶段计划` | `Codex` |
