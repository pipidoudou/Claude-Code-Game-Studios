# Orchestrator Architecture Design

## Goal

这份文档定义 `orchestrator` 的完整架构设计。

目标不是再描述“它应该做什么”，而是回答这些实现层问题：

- `orchestrator` 在系统里到底由哪些模块组成
- 每个模块读什么、写什么、怎么协作
- 它的运行态状态机是什么
- 它如何决定下一步
- 它如何从“会组织文档”升级到“会驱动真实 Agent 开发游戏”

## Design Scope

当前架构设计只覆盖抖音虚拟世界系统里的主控层，不覆盖：

- Lua 具体实现细节
- Unity 编辑器内部实现细节
- AI 资源生成算法细节

但它必须能协调这些能力。

## Design Drivers

这份架构设计由下面几条约束驱动：

1. 目标是高自动化，而不是纯人工流程记录
2. 生成结果必须尽量符合抖音虚拟世界规范
3. 工件必须可追溯，不只存在于会话里
4. 主控不能吞掉所有专业角色
5. 必须支持从一个样本扩展到多个 feature

## Orchestrator System Boundary

`orchestrator` 的职责边界如下：

### In Scope

- 阶段识别
- 工件完整性检查
- 任务包生成和派发顺序
- gate 执行
- 验证结果汇总
- reconciliation 决策
- 运行态状态记录

### Out Of Scope

- 自己直接实现所有 Lua
- 自己直接完成所有 Unity 配置
- 自己定义玩法细则
- 自己替代 checker 或 Unity MCP

## High-Level Architecture

```text
User / GDD
-> Intake Analyzer
-> Contract Coordinator
-> Task Pack Planner
-> Dispatch Controller
-> Validation Aggregator
-> Reconciliation Engine
-> Runtime State Store
```

这不是一条严格单向流水线，而是一个围绕工件循环推进的主控系统。

## Core Components

## 1. Intake Analyzer

### Responsibility

- 识别当前 feature 的需求类型
- 判断当前阶段从哪里开始
- 识别缺失工件

### Inputs

- 用户需求
- GDD
- 当前项目状态

### Outputs

- 当前阶段判断
- 缺失工件列表
- 下一步建议

### Example Decisions

- 已有 GDD 但没有契约：进入 `Contract Build`
- 已有契约但没有任务包：进入 `Task Pack Build`
- 已有任务包和验证报告：进入 `Reconciliation`

## 2. Contract Coordinator

### Responsibility

- 确认 feature 是否已有契约
- 确认契约是否覆盖 Scene、Lua、UI、Validation
- 将命名和边界作为事实来源对外提供

### Inputs

- GDD
- 现有契约
- 平台规范

### Outputs

- 当前契约状态
- 契约缺口
- 契约更新建议

### Notes

`Contract Coordinator` 自己不等于 `architect`，但它主要消费 `architect` 的产出。

## 3. Task Pack Planner

### Responsibility

- 从契约生成或更新任务包
- 计算依赖关系
- 输出分发顺序

### Inputs

- 契约
- 角色能力模型
- 现有任务包

### Outputs

- 文档版任务包
- 结构化任务包
- dispatch pack
- runboard 所需顺序信息

## 4. Dispatch Controller

### Responsibility

- 执行 pre-execution gate
- 确认哪些任务已 ready
- 决定当前应该派发给谁

### Inputs

- 任务包
- gate 结果
- 当前运行态状态

### Outputs

- 当前派发动作
- 等待项
- 运行态状态变更

### Core Rule

没有通过 gate，不得继续派发。

## 5. Validation Aggregator

### Responsibility

- 收集 checker、MCP 回读、人工验证结论
- 生成统一验证报告
- 发现缺失的验证维度

### Inputs

- checker 结果
- Unity MCP 回读结果
- 契约
- 执行结果

### Outputs

- 文档版验证报告
- 结构化验证报告
- 偏差摘要
- `root_cause` 判断

## 6. Reconciliation Engine

### Responsibility

- 分类偏差
- 优先读取 `root_cause.level`
- 分配责任角色
- 判断自动修正还是升级给用户
- 生成下一轮 follow-up tasks

### Inputs

- 验证报告
- 契约
- 当前轮次状态

核心约束：

- 如果验证报告已提供 `root_cause`，Reconciliation Engine 不能退化成只按 symptom 分派任务

### Outputs

- reconciliation 结果
- 下一轮任务草案
- `advance / fix_then_repeat / escalate`
- `source_root_cause_level / root_cause_applied`

## 7. Runtime State Store

### Responsibility

- 保存每一轮运行态事实
- 不让事实只存在于对话里

### Current Files

- `output/agent-runs/<feature>/<round>/status.json`
- `output/agent-runs/<feature>/<round>/run-log.md`
- `task-pack.json`
- `validation-report.json`
- `reconciliation.json`

其中：

- `validation-report.json` 推荐承载 `root_cause`
- `reconciliation.json` 推荐承载 `source_root_cause_level` 与 `root_cause_applied`

### Long-Term Role

它将成为 `orchestrator` 的可恢复状态源。

## Runtime State Machine

`orchestrator` 当前建议采用下面的状态机：

```text
idle
-> analyzing
-> contract_ready
-> task_pack_ready
-> ready_to_start
-> in_progress
-> validating
-> reconciling
-> completed

blocked
escalated
```

## State Definitions

| State | Meaning |
|------|------|
| `idle` | 尚未开始处理该 feature |
| `analyzing` | 正在识别阶段和缺失工件 |
| `contract_ready` | 契约已就绪 |
| `task_pack_ready` | 任务包和派发信息已就绪 |
| `ready_to_start` | gate 已通过，可启动真实执行 |
| `in_progress` | 正在执行任务 |
| `validating` | 正在汇总验证结果 |
| `reconciling` | 正在生成下一轮决策 |
| `completed` | 当前轮次已完成 |
| `blocked` | 有阻断项，无法继续 |
| `escalated` | 必须等待用户决策 |

## State Transition Rules

### `idle -> analyzing`

- 有新需求或新 GDD

### `analyzing -> contract_ready`

- 已确认契约存在且可用

### `contract_ready -> task_pack_ready`

- 任务包和结构化任务已生成

### `task_pack_ready -> ready_to_start`

- 相关 gate 已通过
- 运行态目录已准备

### `ready_to_start -> in_progress`

- 首条任务已真实派发

### `in_progress -> validating`

- 前置执行结果已返回

### `validating -> reconciling`

- 验证报告已形成

### `reconciling -> completed`

- 已形成下一步决策并写回运行态

### Any -> `blocked`

- gate 未过
- 缺关键工件
- 有阻断偏差未修复

### Any -> `escalated`

- 需要用户做高影响决策

## Core Data Contracts

`orchestrator` 的运行依赖下面 3 个结构化核心工件：

1. `task-pack.json`
2. `validation-report.json`
3. `reconciliation.json`

当前它们已经在 `Coin Collection` 中有运行态落点。

未来如果要实现真正的自动化主控，这 3 个文件就是它的最小工作数据面。

## Gate Architecture

`orchestrator` 不直接“相信”工件，而是通过 gate 判断是否可推进。

## Gate Types

### Pre-Execution Gate

- 检查任务包文档版和 JSON 版是否一致

### Pre-Reconciliation Gate

- 检查验证报告文档版和 JSON 版是否一致

### Unified Artifact Health Check

- 汇总当前 feature 的工件健康状态

## Gate Policy

- gate 未通过：禁止推进到下一个执行阶段
- gate 通过：允许推进，但不代表功能已完成

## Decision Engine Policy

`orchestrator` 的决策引擎建议使用下面的优先顺序：

1. 先看是否符合平台规范
2. 再看是否具备工件完整性
3. 再看是否具备执行输入
4. 再看是否存在阻断偏差
5. 最后才看是否需要升级给用户

这保证系统优先防止“做错方向”而不是“做慢一点”。

## Example: Coin Collection Round 01

在当前 `Coin Collection` 中，`orchestrator` 的运行路径应该是：

```text
contract_ready
-> task_pack_ready
-> ready_to_start
-> in_progress
-> validating
-> reconciling
-> completed or fix_then_repeat
```

当前我们已经把它推进到了：

- `ready_to_start`
- 再到 `in_progress`

这说明架构设计已经不只是理论层。

## Capability Validation Integration

`orchestrator` 不只跟踪任务是否完成，还应跟踪能力是否被验证。

推荐每轮同时维护：

- `delivery_status`
- `capability_status`

这使系统能够回答：

- 某个角色是否真的证明了自己的开发能力
- 还是只是完成了一次表面动作

## Recommended File Map

### Stable Design Docs

- [docs/orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md)
- [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md)
- [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md)
- [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)

### Feature Runtime

- `output/agent-runs/<feature>/<round>/status.json`
- `output/agent-runs/<feature>/<round>/run-log.md`
- `output/agent-runs/<feature>/<round>/task-pack.json`
- `output/agent-runs/<feature>/<round>/validation-report.json`
- `output/agent-runs/<feature>/<round>/reconciliation.json`

## Implementation Milestones

## M1. Design-Complete Orchestrator

完成标准：

- 职责、状态机、工件、gate、决策路径都已文档化

## M2. Runtime-Tracked Orchestrator

完成标准：

- 至少一个 feature 拥有真实运行态目录
- `status.json` 和 `run-log.md` 会被实际更新

## M3. First Real Closed Loop

完成标准：

- `Coin Collection` 完成第一轮真实执行、验证、修正

## M4. Reusable Orchestrator

完成标准：

- 第二个 feature 也能走同样流程

## Non-Goals

当前这份架构设计不要求：

- 现在就实现自动调度器代码
- 现在就接入真正的多 Agent runtime
- 现在就做复杂 UI 控制台

但它已经为这些后续实现提供了边界。

## Conclusion

`orchestrator` 的最终定位不是“强一点的助手”，而是：

`一个围绕契约、任务包、验证报告和运行态状态机，持续驱动 Agent 开发游戏的主控系统`

当它完成第一轮真实闭环后，系统才会第一次真正证明自己具备“让 Agent 开发游戏”的能力。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 orchestrator 的完整架构设计` | `Codex` |
