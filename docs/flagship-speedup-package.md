# Flagship Speed-Up Package

## Purpose

这份文档定义当前旗舰样本阶段的提速改造包。

目标不是增加新玩法，而是减少后续每一轮都重复消耗在：

- prefab / scene 交互壳试错
- 世界文字显示试错
- 目标推进被多事件覆盖
- round 粒度过细导致的工件开闭成本

## Why It Is Needed

`elemental-tycoon` 的 `round-01` 到 `round-08` 已经证明：

- 真实玩法链能持续推进
- 规则、checker、validation、reconciliation 能闭环

但当前节奏仍然偏慢，主要不是代码实现慢，而是：

1. 已知稳定模式还没有模板化
2. 新对象默认仍按“重新搭一遍”处理
3. round 切片太窄，工件收口频率过高

## Package Scope

提速改造包包含 4 条主线：

1. 稳定模式模板化
2. round 粒度升级为“可玩阶段包”
3. 把空间布局设计提前到 Unity 接线之前
4. 把高频正确做法提前到生成入口，而不是等 debug

## Track 1: Stable Pattern Templates

优先固化下面几类已验证模式：

### A. Interaction Prefab Shell

适用对象：

- 经营节点
- 挑战入口
- 解锁区

稳定模式：

- root:
  - `MeshFilter`
  - `MeshRenderer`
  - `DouyinNetworkGuid`
  - `DouyinScript`
  - `Rigidbody`
  - `trigger collider`
- child:
  - `SolidCollider`
  - non-trigger collider

### B. World Prompt Text Pattern

适用对象：

- 世界空间提示
- 节点状态提示
- 挑战入口提示

稳定模式：

- 提示文本不要依赖父物体的非等比缩放
- 不要默认使用“朝向相机”作为首选方案
- 优先使用固定世界朝向 + 逆父级缩放补偿
- root 物体的 pulse 不应直接污染文字可读性

### C. Objective Refresh Pattern

适用对象：

- 多事件共同影响 HUD 目标的 feature

稳定模式：

- 各个事件 listener 不直接长期写死最终 objective
- objective 应统一通过总状态收敛函数决定
- 事件 listener 负责触发 `RefreshObjectiveFromState()`，不是互相覆盖最终文案

### D. Minimum Runtime Debug Pattern

适用对象：

- 所有交互类 View
- 所有关键编排 System

最小日志集合：

- `Awake`
- `Start`
- 触发入口
- 当前状态快照
- 系统调用结果

## Track 2: Playable Stage Pack Rounds

从现在开始，round 的默认粒度不再优先使用“单对象微切片”，而是：

`一个可玩阶段包`

一个阶段包至少应包含：

- 一个玩家可感知的目标推进
- 一组相互依赖的玩法对象
- 对应 HUD / 世界提示
- 同轮 QA / review / reconciliation

不建议再把 round 默认切成：

- 只加一个对象
- 只改一个 HUD 文案
- 只接一个小 prefab

除非：

- 当前在处理 blocker
- 当前在做 smoke test
- 当前在做单变量根因实验

## Track 3: Generation-Time Enforcement

## Track 3: Spatial Layout Before Scene Wiring

后续旗舰样本扩张不能再按“当前哪里有空位就摆哪里”的方式推进。

默认要求：

1. `game-designer` 先定义空间体验目标和玩家动线
2. `ui-art` 先定义世界提示、视线焦点和可读性区
3. `technical-artist` 先定义占位体量和轮廓层级
4. `architect` 把这些内容冻结成 `layout contract`
5. `unity-configurer` 只能按 contract 落对象

禁止顺序：

1. 先由 `unity-configurer` 临场摆对象
2. 再由其他角色事后解释为什么这样摆

布局 contract 至少必须回答：

- 基地区、主循环区、扩张区、挑战区、预留区在哪里
- 玩家出生后先看到什么
- 主路径如何前进
- 哪些坐标带留给未来 round

## Track 4: Generation-Time Enforcement

提速不等于放松规范，而是把规范更早落实。

后续生成默认要求：

1. 先用稳定模板起步
2. 再做 feature 局部差异
3. 最后由 checker/gate 做兜底

不建议的顺序：

1. 先自由生成
2. 再靠 review/debug 收拾残局

## Expected Impact

完成提速改造包后，后续 round 应体现这些变化：

1. 新经营节点和挑战入口不再重复探索交互壳
2. 世界文字问题不再每轮重查一遍
3. 对象不会继续被临时堆到地面边缘
4. objective 推进不再被多个 listener 互相覆盖
5. 每轮产出从“一个修补点”提升到“一个可玩阶段”

## Adoption Rule

提速改造包不是单独的参考文档。

它应被：

- `producer`
- `architect`
- `lua-programmer`
- `unity-configurer`
- `review-checker`
- `orchestrator`

共同采用。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化旗舰样本提速改造包` | `Codex` |
