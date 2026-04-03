# Agent Game Dev Capability Model

## Purpose

这份文档定义“让 Agent 真正具备开发游戏能力”所需要的核心能力模型。

目标不是只让 Agent 会读文档、会走流程，而是让它们能够围绕一个接近上线原型级的旗舰样本完成：

- 设计理解
- 规则落地
- Lua 编写
- Unity 配置
- 验证与修正

## Core Principle

一个能开发游戏的 Agent，不等于“会写代码”。

它至少要同时具备 4 类能力：

1. 需求理解能力
2. 规范约束能力
3. 实现执行能力
4. 验证修正能力

如果缺任意一类，最后都会退化成：

- 只会写点代码
- 或只会写点文档
- 或只会检查但不会推进

## Capability Layers

## 1. Design Understanding

### What It Means

Agent 能把玩法需求、GDD、系统目标理解成可执行规则。

### Required Behaviors

- 识别玩法目标
- 识别首轮范围和非目标
- 识别对象、事件、UI、反馈需求
- 识别哪些信息缺失，需要回写契约

### Failure Mode

- 直接把模糊需求翻成代码
- 忽略玩法边界，擅自扩写系统

## 2. Platform Compliance

### What It Means

Agent 生成出来的 Lua 和 Unity 配置要尽量符合抖音虚拟世界规范。

### Required Behaviors

- 遵守 Lua 模块结构约定
- 遵守 `Register / System / Model / View` 角色边界
- 遵守 `DouyinWorldRoot / CustomScriptsPath / NetSpawnObjectAsset` 等配置约束
- 不擅自绕开 checker 和 MCP 可验证规则
- 能先经过 `P0 blocker rules`，再按角色加载最小规则切片，而不是每次吞掉所有规范

### Failure Mode

- 逻辑能跑，但不符合平台规范
- 场景能配，但和脚本命名不一致
- 规则数量增加后没有分层消费入口，导致 Agent 失速或选择性忽略

## 3. Implementation Execution

### What It Means

Agent 能真正产出可落地的实现工件，而不是只给建议。

### Required Behaviors

- Lua Agent 能写最小脚手架和后续实现
- Unity Agent 能按契约创建对象、挂脚本、接组件
- UI / 资源 Agent 能提供最小可用占位方案
- 主控 Agent 能真正发起一轮执行

### Failure Mode

- 只有文档，没有可执行产物
- 只有建议，没有交付

## 4. Validation And Repair

### What It Means

Agent 不只会生成，还会验证和修正。

### Required Behaviors

- checker 能发现静态结构问题
- Unity MCP 能回读真实场景状态
- `architect` 能把偏差回写契约
- `orchestrator` 能把偏差转成下一轮任务
- `review-checker` 能区分 symptom 和根因层级，不把框架初始化问题误报成业务实现问题

### Failure Mode

- 只会生成，不会验
- 验完了也不会继续推进

## Role Capability Requirements

| Role | Must Have Capabilities |
|------|------|
| `producer` | 范围控制、风险管理、handoff 组织、阶段目标维护 |
| `game-designer` | 需求理解、规则收敛、玩法边界识别 |
| `architect` | 契约建模、命名约束、偏差回写、跨域同步 |
| `lua-programmer` | 平台规范、Lua 实现、静态自检 |
| `unity-configurer` | Unity 配置、对象接线、MCP 可验证修改 |
| `ui-art` | UI / 资源描述落地、占位方案设计、命名一致性 |
| `technical-artist` | 占位资源、反馈效果、资源替换边界、可读性保障 |
| `review-checker` | 静态规则检查、偏差提取、根因分层、验证报告组织 |
| `qa-tester` | 回归矩阵、体验缺陷收集、真实 playtest 输出 |
| `unity-inspector` | Unity 只读回读、配置核验、场景事实确认 |
| `orchestrator` | 阶段推进、任务派发、结果整合、下一轮决策 |

## Minimum Capability Bar For “Can Develop Games”

如果要说“当前系统里的 Agent 已具备开发游戏能力”，至少要满足：

1. 能把 GDD 转成契约
2. 能把契约转成任务包
3. 能真实产出 Lua 或 Unity 工件
4. 能验证产物是否符合规范
5. 能基于验证结果生成下一轮修正任务
6. 能按 `P0 / role pack / feature contract / rule catalog` 的层次消费规范

少任意一项，都还只是“辅助工具链”，不算真正具备开发能力。

## Flagship And Smoke-Test Strategy

`Coin Collection` 当前不是系统主目标游戏，而是 smoke test 样本。

它主要用来快速验证：

- 需求理解能力是否够
- 规范约束是否够
- Agent 是否能真实执行
- 验证与修正链路是否成立

`Elemental Tycoon` 才是当前主能力验证样本。

它主要用来验证：

- `producer` 是否能控范围、控风险、组织 handoff
- `game-designer` 是否能把经营 + 轻战斗设计成可执行系统
- `architect` 是否能稳定传播跨 Lua / Unity / UI 的契约变更
- `lua-programmer`、`unity-configurer`、`ui-art`、`technical-artist` 是否能形成真实工作室协作
- `review-checker` 和 `qa-tester` 是否能推动真实下一轮修复
- `orchestrator` 是否能围绕旗舰样本完成至少两轮闭环

## Next Capability Milestone

当前最值得验证的能力里程碑不是“做出更多文档”，而是：

`让 elemental-tycoon 证明至少两轮真实 Agent 执行 + 验证 + 修正。`

这将是系统第一次证明“Agent 确实能围绕接近上线原型的样本开发游戏”，而不只是“能描述如何开发游戏”。

下一步的能力升级重点不应是继续无上限补规则，而应是：

- 高频错误先进 `P0`
- 角色专属规则进 `Role Packs`
- feature 局部经验留在 feature contract
- 可被 checker 消费的规则进入 `Rule Catalog`

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Agent 游戏开发能力模型` | `Codex` |
| `2026-04-01` | `补充分层消费规范的能力要求，降低规则膨胀后的执行摩擦` | `Codex` |
