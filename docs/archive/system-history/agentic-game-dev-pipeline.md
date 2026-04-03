# Agentic Game Dev Pipeline

## Goal

这份文档定义“高自动化抖音虚拟世界游戏开发系统”的标准流水线。

目标不是让主控 Agent 亲自把游戏写完，而是让它能够：

- 接收 GDD 或自然语言需求
- 生成标准契约和任务包
- 把任务稳定分发给不同 Agent
- 用 checker、MCP 回读和契约比对验证结果
- 在多轮迭代中持续保持 Lua、Unity、UI、资源配置一致

## Core Principle

系统的中心不是“代码”，而是“契约驱动的协作”。

固定顺序如下：

```text
需求 / GDD
-> 玩法契约
-> Agent 任务包
-> Agent 执行
-> 自动验证
-> 差异回灌到契约
-> 下一轮迭代
```

每一层都必须留下可复用工件，而不是只留下聊天记录。

## Required Artifacts

每个玩法或系统至少要有下面 4 类工件：

1. 需求工件
   - GDD
   - 用户补充约束
   - 平台约束

2. 契约工件
   - Lua-Unity 对接契约
   - 命名与资源约定
   - 自动检查与人工验收标准

3. 执行工件
   - Agent 任务包
   - Lua 模块脚手架
   - Unity 场景配置任务
   - UI / 资源占位清单

4. 验证工件
   - checker 输出
   - MCP 回读报告
   - 与契约差异的修正建议

## Pipeline Stages

## Stage 1: Intake

输入：

- 用户需求
- 外部 GDD
- 已有项目基线

主责任 Agent：

- `game-designer`
- `architect`

产出：

- 玩法目标摘要
- 范围边界
- Phase 切片
- 关键不做项

通过标准：

- 能明确回答“第一版要做什么，不做什么”
- 能明确回答“最小可验证闭环是什么”

## Stage 2: Contract Build

输入：

- Intake 结果
- 项目现状
- 平台和框架规范

主责任 Agent：

- `architect`

产出：

- Lua-Unity 对接契约
- 场景对象清单
- Lua 模块清单
- 资源 / 命名契约
- 验收计划

通过标准：

- Lua、Unity、UI、资源都能从同一份契约读到自己的任务
- 契约中已区分自动检查项和人工验证项

## Stage 3: Task Pack Build

输入：

- Lua-Unity 对接契约

主责任 Agent：

- `architect`
- `orchestrator`

产出：

- 面向不同 Agent 的任务包
- 每个任务包的输入、输出、边界、禁止事项
- 任务执行顺序和依赖关系

通过标准：

- 每个任务都能单独派发
- 不同 Agent 不需要猜彼此产出格式

## Stage 4: Agent Execution

输入：

- Agent 任务包

主责任 Agent：

- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `review-checker`

产出：

- Lua 文件
- Unity 场景对象和组件配置
- 资源或占位资源
- 验证结果

执行规则：

- Agent 只按任务包边界工作
- 命名变化必须先回写契约
- 不得绕过契约直接新增临时命名

## Stage 5: Validation

输入：

- Agent 产出
- 契约

主责任 Agent：

- `review-checker`
- `unity-inspector`

产出：

- checker 结果
- MCP 回读报告
- 契约偏差列表
- 修正任务

验证方式：

- 静态规则检查
- Unity MCP 只读回读
- 人工调试器验证

## Stage 6: Reconciliation

输入：

- 验证结果

主责任 Agent：

- `architect`
- `orchestrator`

产出：

- 更新后的契约
- 下一轮任务包
- 误报 / 漏报修正点

通过标准：

- 契约重新成为事实来源
- 不把运行时发现停留在口头层面

## Agent Roles

| Agent | Responsibility | Must Not Do |
|------|------|------|
| `orchestrator` | 决定阶段、派发任务、整合结果 | 越权直接替所有角色实现 |
| `game-designer` | 把玩法需求收敛成可交付规则 | 直接决定 Unity 技术细节 |
| `architect` | 维护契约与任务包 | 跳过验证直接认定已完成 |
| `lua-programmer` | 生成和修正 Lua 模块 | 擅自改 Unity 对象命名 |
| `unity-configurer` | 配场景、对象、脚本挂载、引用 | 擅自改 Lua 模块命名 |
| `ui-art` | UI、动画、模型、特效资源对接 | 擅自定义新事件或新系统 |
| `review-checker` | 运行静态检查和一致性检查 | 擅自修改产品需求 |
| `unity-inspector` | 通过 MCP 做只读核验 | 擅自写入业务逻辑 |

## Contract-First Rules

- 先有契约，再有实现
- 先有命名约定，再有引用
- 先有任务包，再有 Agent 执行
- 先有验证结果，再认定“完成”

不允许的工作方式：

- 让 Lua Agent 自己猜场景对象名
- 让 Unity Agent 自己猜脚本模块路径
- 先做一堆实现，最后才补文档
- 发现偏差只在对话里说明，不回写工件

## Task Pack Schema

每个 Agent 任务包至少包含下面字段：

| Field | Purpose |
|------|------|
| `task_id` | 任务唯一标识 |
| `role` | 对应 Agent 角色 |
| `goal` | 本任务唯一目标 |
| `inputs` | 依赖的契约、文件、场景或资源 |
| `must_produce` | 必须交付的产物 |
| `must_not_change` | 禁止修改的边界 |
| `validation` | 完成后如何验收 |
| `handoff_to` | 下一个消费该产物的 Agent |

## Validation Matrix

| Area | Primary Validation | Secondary Validation |
|------|------|------|
| Lua 结构 | checker | code review |
| Unity 场景对象 | MCP 回读 | 人工场景确认 |
| 组件字段 | MCP 回读 | 人工 Inspector spot check |
| 资源命名 | 契约比对 | 项目目录检查 |
| UI 表现 | 人工调试 | 契约比对 |
| 玩法闭环 | 人工调试 | 日志 / 事件检查 |

## What The Main System Should Build Next

为了让系统真正能“自动化开发小游戏”，后续优先建设这些能力：

1. `GDD -> Contract` 生成器
2. `Contract -> Agent Task Pack` 生成器
3. `Task Output -> Validation Report` 汇总器
4. `Unity MCP` 的只读报告标准格式
5. `Lua 脚手架` 的任务化生成模板

## Immediate Application

当前第一份真实样本建议使用：

- GDD: `/Users/tiger/Desktop/CoinCollection-GDD.md`
- 契约: [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

下一步不直接做玩法实现，而是先生成：

- Coin Collection 的 Agent 任务包
- 任务包对应的验收清单

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Agent 驱动游戏开发流水线` | `Codex` |
