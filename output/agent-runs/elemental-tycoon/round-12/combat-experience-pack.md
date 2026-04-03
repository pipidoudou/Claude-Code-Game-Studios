# Elemental Tycoon Round-12 Combat Experience Pack

## Purpose

这份工件定义 `round-12` 的战斗体验目标。

它不是 Lua 设计，也不是 Unity 摆位说明，而是先回答：

- 玩家这一轮到底在和什么战斗
- 战斗应该产生什么感受
- 哪些反馈是最小必需的

## Experience Goal

本轮玩家应第一次明确感知到：

- 自己进入了一个战斗阶段
- 面前的是一个需要被击败的目标，而不是一个功能节点
- 命中会产生阶段推进
- 击败目标后会有清晰完成感和奖励感

## Combat Roles

### `ET_CombatArena_F`

作用：

- 宣布战斗阶段开始
- 表达战斗边界或战斗区域
- 把玩家注意力导向真正主目标

不能承担：

- 直接作为本轮唯一主目标
- 代替 sentinel 完成主要命中逻辑

### `ET_ElementalSentinel_F`

作用：

- 本轮真正战斗主目标
- 承接玩家 `Throw` 输入
- 提供命中反馈、战斗状态反馈和击败反馈

### `ET_BattleGate_Zeta`

作用：

- 表达“战斗已完成”
- 发放奖励并收口本轮

## Combat Rhythm

本轮默认节奏：

1. 玩家前往 arena
2. arena 激活并提示战斗开始
3. sentinel 进入可攻击态
4. 玩家通过 `Throw` 进行数次命中
5. sentinel 进入击败态
6. zeta 完成态出现
7. 奖励发放并回流现有经济系统

## Required Feedback

### Hit Feedback

- 玩家每次命中 sentinel 时，目标必须有可读反馈
- 允许使用：
  - 颜色变化
  - 尺寸脉冲
  - 世界文字变化
  - 奖励式短弹字
- 本轮还必须冻结最小元素效果分层，不能只剩“按钮点击 -> 数值变化”：
  - `trial / charge` 使用偏冷色的能量效果
  - `delta / epsilon` 使用更亮的挑战色效果
  - `sentinel` 使用更强烈的战斗命中效果
  - 至少同时包含 `投射体` 和 `命中爆点` 两层

### State Feedback

- sentinel 至少要有：
  - 未激活
  - 激活
  - 受击推进中
  - 已击败

### Completion Feedback

- sentinel 击败后，玩家必须能立刻读出：
  - 战斗已结束
  - 下一步是收奖励 / 进入完成终点

## Constraints

- 不做复杂移动 AI
- 不做完整受伤系统
- 不做独立复杂战斗相机
- 不做第二套输入
- 不引入新资源体系

## Validation Questions

QA 至少要回答：

1. 玩家是否明确意识到自己正在打一个真实战斗目标
2. 命中反馈是否足够明确
3. 战斗完成是否有清晰的终点感
4. 本轮是否已经不再像“按钮验证”
