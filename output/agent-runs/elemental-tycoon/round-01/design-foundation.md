# Elemental Tycoon Round 01 Design Foundation

## Round Intent

Round 01 要交付的不是“更大的世界”，而是“更完整的第一局体验”。

玩家在这一轮里应该能清楚经历：

1. 我在什么地方
2. 我现在要先做什么
3. 我的资源从哪里来
4. 我为什么要建造或升级
5. 我什么时候进入战斗
6. 战斗为什么对经营有价值

## Target Player Path

### Step 1: Enter The Base

玩家出生在元素基地核心区，第一眼就能看到：

- 核心基地
- 第一类可交互建造位
- 基础 HUD 提示

### Step 2: Understand The First Goal

HUD 与世界空间提示告诉玩家：

- 先激活第一类采集建筑
- 采集建筑会持续提供基础元素资源

### Step 3: Start The Economy Loop

玩家通过第一类采集建筑开始获得：

- 基础元素
- 基础货币或等价收益

### Step 4: Upgrade Or Expand

玩家获得第一轮收益后，能立刻看到：

- 升级当前建筑
或
- 解锁下一个建造点

两者至少有一个真实可选。

### Step 5: Reach The Battle Gate

当经济达到首轮门槛后，玩家会被引导去：

- 第一个轻战斗入口

这个入口必须表达清楚：

- 进入后能拿到什么
- 为什么值得去

### Step 6: Return Reward To Economy

战斗结束后，奖励必须回到经营主循环里，表现为：

- 新资源
或
- 货币提升
或
- 生产效率加成

## Core System Relationship

### Economy -> Building

资源增长推动建造和升级。

### Building -> Battle

更好的建筑或经济门槛决定何时进入第一战斗入口。

### Battle -> Economy

战斗奖励必须回流经济，不允许成为独立支线。

## Round 01 Design Constraints

- 只做 1 条基础资源链
- 只做 1 类建造位
- 只做 1 个战斗入口
- 不做多层复杂数值体系
- 不做“看起来很大但没有主路径价值”的内容

## UX Priorities

### Priority 1

玩家永远知道当前最该做什么。

### Priority 2

HUD 和世界空间 UI 不能同时说不同的话。

### Priority 3

战斗奖励必须立刻被看见，而不是埋在后台数值里。

## Open Questions Deferred To Later Rounds

- 第二类元素资源何时进入
- 战斗入口是波次还是单次挑战
- 建造位是否允许分支选择
- 是否加入更明显的基地装饰成长

这些都不是 Round 01 blocker。

## Design Exit Criteria

- `architect` 能基于这份 foundation 冻结 contract
- `lua-programmer` 能按这条路径实现经济 / 建造 / 战斗主循环
- `unity-configurer` 能按这条路径搭基地、建造位和战斗入口
- `qa-tester` 能按这条路径写首轮 playtest
