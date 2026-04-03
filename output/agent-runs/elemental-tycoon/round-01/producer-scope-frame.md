# Elemental Tycoon Round 01 Scope Frame

## Round Goal

Round 01 的目标不是把 `elemental-tycoon` 做成完整经营游戏，而是把旗舰样本的第一条完整玩家主路径落成可执行工作室工件：

1. 开局目标清楚
2. 基础经济循环清楚
3. 第一类建造与升级循环清楚
4. 第一类轻战斗入口清楚
5. 奖励回流经营清楚
6. validation / QA / reconciliation 能基于真实结构展开

## In Scope

- 1 条完整开局主路径
- 1 类基础元素资源
- 1 类采集建筑
- 1 条升级路径
- 1 个轻战斗入口
- 1 套最小 HUD
- 1 套世界空间提示
- 1 套 AI 占位资源策略
- 1 轮 validation
- 1 轮 QA playtest

## Out Of Scope

- 多人强联网经营
- 复杂社交循环
- 多区域大型地图
- 多种敌人体系
- 高保真终版美术
- 大量元素链并行

## Phase Target

当前阶段目标：`prototype -> playable` 之间的首轮过渡。

我们要证明的是：

- 工件链能驱动旗舰样本
- 各角色边界清楚
- 后续下一轮能围绕真实 validation / QA 收敛

## Priority Order

1. 主路径完整
2. 平台规范正确
3. 可读性足够
4. 占位美术统一
5. 内容量扩展

## Current Risks

| Risk | Impact | Owner | Mitigation |
|------|------|------|------|
| 经营循环设计过大 | Round 01 无法收敛 | `producer` | 严格限制为 1 条资源链 |
| HUD 与世界空间 UI 边界不清 | Unity 与 UI handoff 混乱 | `architect` | contract 中固定 `HUDRoot / anchor / data mapping` |
| 战斗系统抢走范围 | 主样本退化成动作 demo | `game-designer` | 战斗只服务经营回流 |
| 占位美术需求过大 | 技术美术工作量膨胀 | `technical-artist` | 只出命名、反馈、替换策略 |
| QA 只测单点功能 | 无法验证主路径 | `qa-tester` | 强制围绕完整玩家路径出报告 |

## Handoff Rhythm

1. `producer` 固定范围
2. `game-designer` 固定主路径和体验目标
3. `architect` 冻结 contract
4. `lua-programmer` 与 `unity-configurer` 并行推进
5. `ui-art` 与 `technical-artist` 补可读性与占位策略
6. `review-checker` 先产出结构化 validation
7. `qa-tester` 再给主路径和体验缺口
8. `orchestrator` 结合两者生成下一轮任务

## Blocker Ownership

- 规则 blocker：`review-checker`
- 场景 / Loader blocker：`unity-configurer`
- 玩法范围 blocker：`producer + game-designer`
- 契约边界 blocker：`architect`
- 可读性 blocker：`ui-art`

## Exit Criteria For Producer Step

- Round 01 的 in-scope / out-of-scope 明确
- 风险 owner 明确
- handoff 顺序明确
- 下一棒可直接交给 `game-designer`
