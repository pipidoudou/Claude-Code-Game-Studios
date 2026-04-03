# Round 01 Criteria

## Purpose

这份文档定义 `Coin Collection` 第一轮真实闭环的：

- Start Criteria
- Completion Criteria

目标是让后续判断不依赖主观感觉，而是有一组明确门槛。

## Scope

当前只适用于：

- Feature: `Coin Collection`
- Round: `round-01`

## Round 01 Start Criteria

当且仅当下面条件满足，才允许正式宣布 `Round 01 started`：

### 1. Contract Ready

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md) 已存在
- 契约能覆盖 Scene、Lua、UI、Validation 四个面

### 2. Task Pack Ready

- [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md) 已存在
- [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json) 已存在
- 任务包对齐 gate 已通过

### 3. Validation Report Ready

- [docs/coin-collection-validation-report.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-validation-report.md) 已存在
- [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json) 已存在
- 验证报告对齐 gate 已通过

### 4. Unified Artifact Gate Passed

下面命令通过：

```bash
bash tools/check-coin-collection-artifacts.sh
```

### 5. Runtime Directory Ready

下面文件已就位：

- [output/agent-runs/coin-collection/round-01/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/task-pack.json)
- [output/agent-runs/coin-collection/round-01/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/validation-report.json)
- [output/agent-runs/coin-collection/round-01/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/reconciliation.json)
- [output/agent-runs/coin-collection/round-01/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/run-log.md)
- [output/agent-runs/coin-collection/round-01/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/status.json)

### 6. Dispatch Ready

- [docs/coin-collection-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-dispatch-pack.md) 已存在
- [docs/coin-collection-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-orchestrator-runboard.md) 已存在
- [docs/archive/coin-history/coin-collection-round-01-execution-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-history/coin-collection-round-01-execution-pack.md) 已存在

## Operational Start Signal

即使上面条件满足，也建议以这两个动作作为正式启动信号：

1. 将 `status.json.pre_execution_gate` 更新为通过状态
2. 在 `run-log.md` 中记录 “Round 01 started”

只有这样，才算真正从“准备完成”切换到“执行开始”。

## Round 01 Completion Criteria

当且仅当下面条件满足，才允许宣布 `Round 01 completed`：

### 1. At Least One Real Execution Round Happened

这意味着：

- 至少一项真实任务已经被实际执行
- 不再只是样例文件和准备工件

### 2. Real Validation Result Exists

下面文件中至少已有真实结果：

- [output/agent-runs/coin-collection/round-01/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/validation-report.json)

并且：

- `summary.status` 不再是 `pending`
- 如果报告提供了 `root_cause`，其层级已可被后续 reconciliation 消费

### 3. Real Reconciliation Result Exists

下面文件中至少已有真实结果：

- [output/agent-runs/coin-collection/round-01/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/reconciliation.json)

并且：

- `decision` 不再是 `pending`
- 如验证报告已带 `root_cause`，`reconciliation.json` 应显式记录 `source_root_cause_level`

### 4. Run Log Captures Reality

[output/agent-runs/coin-collection/round-01/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/run-log.md) 至少记录：

- 派发过哪些角色
- 哪些任务完成
- 哪些任务阻塞
- 本轮暴露了哪些系统问题

### 5. Orchestrator Can Make A Next-Step Decision

本轮结束后，主控必须能明确回答下面三选一：

- `advance`
- `fix_then_repeat`
- `escalate`

如果主控还无法做出这类判断，说明这一轮闭环还没真正完成。

## Non-Goals For Completion

下面这些不属于 `Round 01 completed` 的必要条件：

- 游戏功能完全可玩
- UI / 美术资源已打磨
- 所有偏差都被修复
- 第二轮任务已经执行

Round 01 的完成，本质上是在验证“系统已真正跑过一轮”，而不是验证“游戏已经做好”。

## Completion Signal

建议用这两个动作作为正式完成信号：

1. 将 `status.json.status` 更新为 `completed`
2. 在 `run-log.md` 中记录 `Round 01 completed`

## Relationship To Other Docs

- 当前阶段计划见 [docs/current-phase-plan.md](/Users/_work/code/Claude-Code-Game-Studios/docs/current-phase-plan.md)
- Round 01 执行包见 [docs/archive/coin-history/coin-collection-round-01-execution-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-history/coin-collection-round-01-execution-pack.md)
- 运行态约定见 [docs/runtime-artifact-convention.md](/Users/_work/code/Claude-Code-Game-Studios/docs/runtime-artifact-convention.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection Round 01 启动与完成标准` | `Codex` |
| `2026-04-01` | `补充 root_cause 驱动的验证与 reconciliation 完成标准` | `Codex` |
