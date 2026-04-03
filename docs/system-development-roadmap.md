# System Development Roadmap

## Goal

这份路线图定义当前分支后续的系统级开发方向。

目标不是继续零散补工件，而是明确：

- 这个系统真正要解决什么问题
- 哪些能力是核心主线
- 哪些能力是增强项
- 后续阶段应按什么顺序推进

## System Mission

当前要构建的不是某一个抖音虚拟世界小游戏，而是一个：

`能够驱动 Agent 高自动化地开发抖音虚拟世界游戏，并尽量保证生成结果符合平台规范的开发系统`

这句话里有 3 个关键词：

1. `Agent 高自动化`
2. `符合抖音虚拟世界规范`
3. `能支撑从设计到代码到配置到验证的完整流程`

## 4 Core Workstreams

## 1. Platform Compliance

### Priority

最高

### Why It Matters

如果生成出来的 Lua、Unity 配置、Prefab 接线不符合抖音虚拟世界规范，那么无论自动化程度多高，结果都不可用。

所以这条线不是附属检查，而是系统主干。

### Scope

- 抖音虚拟世界平台规则
- Lua 结构规范
- Unity 场景与组件接线规范
- 网络对象与 `NetSpawn` 约束
- 代码和配置的静态 / 场景级验证

### Success Standard

- 生成出的代码和配置大多数情况下不违反已知平台规范
- 规范问题可以被 checker 或 MCP 回读及时发现
- 规范违背能被自动转成修正任务

## 2. Agent Workflow

### Priority

最高

### Why It Matters

即使规范明确，如果没有稳定的 Agent 流程，系统仍然会退回到“主控自己做一切”。

### Scope

- `GDD -> Contract`
- `Contract -> Task Pack`
- `Task Pack -> Execution`
- `Execution -> Validation Report`
- `Validation Report -> Reconciliation`

### Success Standard

- 至少一个接近上线原型级的旗舰样本能完成两轮真实闭环
- 主控与生产协调能围绕任务包、验证报告和 reconciliation 组织执行
- 工件不只存在于对话里，而能沉淀在仓库和运行态目录

## 3. Design Description

### Priority

中

### Why It Matters

系统不能只会写代码和配置，还要能把场景、物体、UI、交互、反馈讲清楚。

否则：

- 程序 Agent 会缺场景语义
- Unity Agent 会缺对象结构
- UI / 资源 Agent 会缺可执行说明

### Scope

- 场景详细描述
- 物体职责与交互描述
- UI 结构和状态描述
- 动画 / 特效 / 音效挂接点描述
- 设计描述到契约的转换

### Success Standard

- 每个 feature 不只拥有代码任务，还拥有足够详细的设计描述
- 设计描述能直接驱动 Lua、Unity、UI 三类 Agent

## 4. AI Asset Generation

### Priority

最低

### Why It Matters

这是很有吸引力的增强方向，但不是当前系统的核心成败点。

如果前面的规范、流程、设计描述还没稳定，AI 生成模型或 UI 资源只会增加噪音。

### Scope

- 用 AI 生成占位模型
- 用 AI 生成 UI 视觉资源
- 尝试生成可替换进项目的基础素材
- 资源替换与命名接入

### Success Standard

- AI 生成资源能作为占位或初版资产使用
- 能被替换进 Unity 项目
- 不破坏既有契约、命名和配置链路

## Recommended Phase Plan

## Phase A: Establish The Flagship Sample Studio Loop

当前最优先做的事：

- 把系统主样本从 `coin-collection` 切换到 `elemental-tycoon`
- 把 `producer` 纳入 Codex 版主流程
- 为旗舰样本建立完整工件链和 round-01 运行态目录

本阶段不追求：

- 第二个大型样本
- 多人强联网经营
- 高保真终版美术

### Exit Criteria

- `elemental-tycoon` 的 GDD、contract、task pack、validation、reconciliation、runboard 全部建立
- `coin-collection` 已明确退到 smoke test
- `producer` 已进入主流程定义

## Phase B: Build The First Playable Flagship Slice

重点：

- 完成 `elemental-tycoon` 的第一条完整玩家主路径
- 让经营、建筑、UI、轻战斗形成第一版可玩闭环

### Exit Criteria

- 玩家可进入世界、完成开局、建造、产出、升级、触发第一场轻战斗并获得回流奖励

## Phase C: Run The First Real Studio Round

重点：

- 用旗舰样本跑完第一轮真实设计到验证闭环
- 真正验证 `producer / architect / lua-programmer / unity-configurer / ui-art / review-checker / qa-tester / orchestrator`

### Exit Criteria

- 至少完成一轮真实派发、验证、reconciliation
- 每个关键角色都有真实工件产出

## Phase D: Run The Second Real Studio Round

重点：

- 根据 validation / QA 结果生成 follow-up tasks
- 证明 Agent 能围绕旗舰样本做第二轮收敛，而不是只会起草第一版

### Exit Criteria

- 完成第二轮真实收敛
- `root_cause + violated_rules + source_rules` 真正驱动下一轮派发

## Phase E: Expand Design Description And AI Asset Assist

重点：

- 扩充设计描述模板
- 让技术美术与 UI 辅助真正服务旗舰样本
- 低风险接入 AI 占位资源工作流

### Exit Criteria

- 设计描述与 AI 占位资源都能服务现有主流程，而不破坏系统主干

## Phase F: Near-Production-Prototype Execution

重点：

- 不再由 round scope 临场决定主产品方向
- 按主计划顺序推进：
  - 战斗原型化
  - 场景与视觉产品化
  - 新手体验和信息设计产品化
- 让 Agent 自主交付能力贯穿每个阶段包

主计划文件：

- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)

### Exit Criteria

- 至少完成一个 `combat prototype stage pack`
- 至少完成一个 `scene / visual productization stage pack`
- 后续 round 不再承担主计划设计，而只执行已冻结的产品路线

## Current Recommendation

当前建议只盯住下面 4 个近程目标：

1. 把平台规范约束继续做强
2. 建立 `elemental-tycoon` 的旗舰样本工件链
3. 把 `producer` 纳入主流程
4. 用旗舰样本完成两轮真实闭环

## Current Status Snapshot

截至 `2026-04-03`，当前实际状态是：

- `coin-collection` 已稳定退到 smoke test
- `elemental-tycoon` 已完成 `round-01` 到 `round-08`
- 当前可验证的旗舰样本基线已包含：
  - extractor activation
  - first battle reward loop
  - extractor Lv2 upgrade
  - passive economy ticks
  - second economy node `ET_RefineryPad_A`
  - first expansion-zone unlock `ET_ExpansionZone_A`
  - post-expansion challenge entry `ET_BattleGate_Beta`
- 近期最重要的方法论升级不是新增玩法，而是：
  - 把 prefab interaction shell、最小调试日志、Unity 调试版本记录、project rule gate 前移到生成与 gate 阶段

因此当前更合理的近程焦点是：

1. 以 `round-11` 作为新的稳定 baseline
2. 用主计划 v2 冻结 near-production-prototype 路线
3. 从 `round-12` 开始执行 `combat prototype stage pack`

当前不建议把主要精力转向：

- 第二个大型样本
- 自动生成复杂模型
- 自动生成高保真视觉资产

## Sample Strategy In This Roadmap

`Coin Collection` 当前承担的是：

- 平台规范 smoke test
- Unity MCP smoke test
- checker / artifact chain 快速回归样本

`Elemental Tycoon` 当前承担的是：

- 旗舰样本
- 精简核心组工作室主验证对象
- 设计、实现、验证、QA、reconciliation 的真实闭环对象
- 稳定模式模板的提炼来源

## Decision Rule

后续如果遇到优先级冲突，统一按这个顺序决策：

1. 先保平台规范
2. 再保旗舰样本工作室闭环
3. 再补设计描述
4. 最后才做 AI 资源生成

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化系统级开发路线图` | `Codex` |
