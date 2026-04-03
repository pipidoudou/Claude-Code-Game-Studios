# Phase 4 Plan Gap Analysis

## Purpose

这份文档用于对比 [PLAN.md](/Users/_work/code/Claude-Code-Game-Studios/PLAN.md) 中 `Phase 4` 的原始计划，与 `elemental-tycoon` 实际执行过程之间的差异。

目标不是追责，而是回答 3 个问题：

1. 原计划哪些内容已经落实
2. 哪些内容是后置补上的
3. 后续要怎样调整流程，才能避免继续把“主计划设计”下沉到每轮 scope 里

## Baseline

原计划位置：

- [PLAN.md](/Users/_work/code/Claude-Code-Game-Studios/PLAN.md)

关注的原始条目：

1. `game-designer` 固定 game pillars、经济与战斗关系
2. `game-designer + ui-art + technical-artist` 先产出空间布局意图、玩家动线、区域分层和占位视觉分区
3. `architect` 固定对象命名、系统边界、layout contract 与跨域约束
4. `lua-programmer` 实现经济和战斗主循环
5. `unity-configurer` 按已冻结的 layout contract 搭建场景
6. `ui-art` 实现 HUD / 世界空间 UI / 引导提示
7. `technical-artist` 提供 AI 占位资源和反馈特效
8. `review-checker` 生成首轮 validation
9. `qa-tester` 输出真实 playtest 和回归报告
10. `orchestrator + producer` 生成下一轮 follow-up

## Executive Conclusion

`Phase 4` 并不是完全没按计划做，而是：

- `1 / 3 / 4 / 5 / 8 / 9 / 10` 基本已经落实
- `2` 明显后置，而且直到 round-09 才形成正式工件
- `6 / 7` 以实现和局部调整的方式存在，但缺少更完整、独立、前置的设计交付

实际执行更接近：

1. 先建立 GDD、contract 和可玩 baseline
2. 再按 round 一轮轮扩玩法
3. 在开发和调试过程中反向发现：
   - 空间布局前置不够
   - 占位视觉规则不够
   - UI / 世界提示的产品化设计不够
4. 再把这些设计约束补进后续 round 的工件和规则

也就是说，之前实际采用的是：

`先进入开发，再在 round 里继续冻结设计`

而不是原计划想要的：

`先把接近上线原型的关键设计冻结，再进入多轮实施`

## Step-By-Step Comparison

### Step 1: Game Pillars / Economy-Battle Relationship

判定：`已落实，但主要沉淀在 GDD，不是独立冻结包`

主要文件：

- [elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md)

已落实内容：

- `Player Fantasy`
- `Core Pillars`
- `First-Version Player Path`
- `Economy / Building / Progression / Battle / UI` 五个系统回路

差异：

- 设计内容足够支撑开发起步
- 但没有形成“设计冻结 -> 再开发”的单独阶段工件
- 后续 round 继续追加内容时，很多中程设计仍靠每轮 scope frame 补充

### Step 2: Spatial Layout / Player Flow / Visual Zoning

判定：`没有在最初期按计划完整落实，属于明显后置补做`

主要文件：

- [round-09/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/spatial-layout-pack.md)
- [round-10/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/spatial-layout-pack.md)
- [round-11/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/spatial-layout-pack.md)

已落实内容：

- round-09 开始，正式冻结：
  - 基地轮廓
  - 玩家主路径
  - 扩张区分层
  - 预留带
- 后续 round 继续按 layout pack 扩展

差异：

- 这类工件不是在最初期就存在
- 它是在场景摆放问题已经暴露后才被提为硬前置
- `ui-art` 与 `technical-artist` 的前置设计交付比较弱，更多是通过实现和修正间接体现
- 个别 round 中仍存在“运行态已修正，但 layout 工件未同步”的情况

结论：

- 这是 `Phase 4` 与原计划偏差最大的地方
- 也是后续节奏慢、反复调试较多的核心原因之一

### Step 3: Architect Freeze

判定：`已落实`

主要文件：

- [elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md)

已落实内容：

- 对象命名
- 系统边界
- Lua / Unity / UI 约束
- validation 维度
- layout contract 的后续吸收

差异：

- 初期 contract 更偏实现契约
- 布局 contract 是后来才补强进去的

### Step 4: Lua Main Loop

判定：`已落实`

已完成内容：

- 经济主循环
- 建造位 / 升级 / passive tick
- 扩张
- 攻击输入
- 多段挑战回流

差异：

- 主要问题不是“没实现”
- 而是某些实现前缺少更前置的设计约束

### Step 5: Unity Configurer After Frozen Layout

判定：`部分落实，前期不满足，后期逐步纠正`

已完成内容：

- 现在多数 round 已要求先出 `spatial-layout-pack` 再接线

差异：

- round-09 之前并没有稳定做到
- 早期存在明显的“哪里有空位就摆哪里”
- 这导致后续花了较多时间在运行态场景修正

### Step 6: UI-Art

判定：`已落实到实现层，但前置设计工件不足`

已完成内容：

- HUD
- 世界空间提示
- 目标提示
- 奖励提示
- 可读性修正

差异：

- 缺少一份更完整的 UI / 信息架构设计包
- 很多 UI 规则是在运行验证中逐步收敛
- 更像“实现 + 调整”，不像“先设计、后实施”

### Step 7: Technical Artist

判定：`已落实到占位实现层，但缺少独立设计冻结`

已完成内容：

- 占位物体
- 提示文字
- 基础颜色与反馈
- 最小攻击反馈

差异：

- 缺少更系统的：
  - 体量语言
  - 材质语言
  - 区域视觉分层
  - 可替换资产边界

### Step 8 / 9 / 10: Validation / QA / Follow-Up

判定：`已落实，而且是当前体系里完成度最高的一段`

已完成内容：

- round 级 task pack
- validation-report
- reconciliation
- status / run-log
- QA 回写
- follow-up round

结论：

- 工作室闭环已经建立
- 当前短板不是“没有闭环”
- 而是“闭环前的前置设计冻结仍然不够强”

## Root Cause Summary

为什么会出现“先开发，再一轮轮补设计”的情况：

1. 原计划足够支持“把旗舰样本跑起来”
2. 但不够支持“如何从 baseline 稳定推进到 near-production-prototype”
3. 团队在真实开发里优先解决了：
   - 平台规范
   - Lua / Unity 接线
   - 工件闭环
   - 运行调试
4. 空间布局、视觉分区、信息设计这些“产品化前置设计”，是在问题暴露后才被提升优先级

## What Must Change Next

后续不能再让 round scope 继续承担“主计划设计”的职责。

必须改成两层：

### Layer 1: Master Development Plan

负责：

- near-production-prototype 的阶段路线
- 先做什么，后做什么
- 每阶段完成标准
- 哪些内容明确不做

### Layer 2: Round Execution Pack

负责：

- 本轮阶段包做什么
- 哪些角色交付
- 如何验证
- 如何收口

## Immediate Recommendations

### 1. 补齐近原型主计划

后续主线应显式冻结为：

1. 战斗原型化
2. 产品化体验：场景与视觉
3. 产品化体验：新手体验和信息设计
4. Agent 自主交付能力贯穿每一步

### 2. 不再把中长期设计下沉到 round scope frame

`producer scope frame` 只能定义本轮阶段包，不能继续承担主计划设计。

### 3. 把 UI-Art / Technical-Artist 的前置产物补成正式工件

至少应新增或强化：

- 场景视觉分区设计
- 世界空间 UI / HUD 信息架构
- 占位资产语言与体量规范

### 4. 要求布局工件与运行事实保持同步

一旦场景运行态修正坐标或分区关系：

- 必须同步更新 layout pack
- 否则设计工件会继续落后于真实实现
