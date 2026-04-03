# Orchestrator MVP Interfaces

## Goal

这份文档把 `orchestrator MVP` 真正收敛成可执行接口，而不是继续停留在职责描述层。

目标是回答 3 个实现问题：

- `orchestrator` 读哪些输入
- `orchestrator` 产出哪些输出
- `orchestrator` 用什么命令运行

## Runtime Command

当前 MVP 的统一入口是：

```bash
bash tools/orchestrate-feature-round.sh <feature> <round> [--write]
```

当前已验证样例：

```bash
bash tools/orchestrate-feature-round.sh coin-collection round-01
bash tools/orchestrate-feature-round.sh coin-collection round-01 --write
```

## Input Contract

`orchestrator` 当前按命名约定读取下面这些文件：

- `docs/<feature>-agent-task-pack.md`
- `docs/examples/<feature>-task-pack-example.json`
- `docs/<feature>-validation-report.md`
- `docs/examples/<feature>-validation-report-example.json`
- `output/agent-runs/<feature>/<round>/status.json`
- `output/agent-runs/<feature>/<round>/run-log.md`
- `output/agent-runs/<feature>/<round>/task-pack.json`
- `output/agent-runs/<feature>/<round>/validation-report.json`
- `output/agent-runs/<feature>/<round>/reconciliation.json`

如果这些文件缺失，MVP 直接失败退出，不做推测补全。

## Gate Interface

当前 MVP 消费 3 条 gate：

1. `task pack alignment`
2. `validation report alignment`
3. `artifact health check`

它们分别映射到下面这些命令：

```bash
bash tools/check-task-pack-alignment.sh <task-pack-doc> <task-pack-json>
bash tools/check-validation-report-alignment.sh <validation-doc> <validation-json>
bash tools/check-feature-artifacts.sh <task-pack-doc> <task-pack-json> <validation-doc> <validation-json>
```

## Output Contract

不带 `--write` 时，MVP 输出一份当前判断摘要：

- `Feature`
- `Round`
- `Current phase`
- `Pre-execution gate`
- `Pre-reconciliation gate`
- `Artifact health gate`
- `Validation status`
- `Reconciliation decision`
- `Next action`
- `Decision`（只在非 `pending` 时输出）

带 `--write` 时，除了终端摘要外，还会回写：

### 1. `status.json`

回写字段：

- `.status`
- `.pre_execution_gate`
- `.pre_reconciliation_gate`
- `.artifact_health_gate`
- `.next_action`
- `.dispatch.orchestrator.delivery_status`
- `.dispatch.orchestrator.capability_status`

### 2. `reconciliation.json`

只在当前阶段是 `reconciling` 且已有明确决策时，回写：

- `.source_root_cause_level`
- `.source_rules`
- `.root_cause_applied`
- `.decision`

如果本轮 `validation-report.json` 提供了 `root_cause.level`，MVP 应优先回写该层级，而不是只根据 symptom 生成决策。
如果本轮报告已经命中 `violated_rules`，MVP 也应优先回写这些 `source_rules`，供 follow-up task 继续消费。

### 3. `run-log.md`

追加一段标准更新块，记录：

- 时间戳
- 当前 phase
- 三条 gate 状态
- 下一步动作

## Phase Decision Interface

当前 MVP 只判断下面 5 个阶段：

- `ready_to_start`
- `in_progress`
- `reconciling`
- `completed`
- `blocked`

判断优先级是：

1. gate 不通过 => `blocked`
2. runtime status 已是 `completed` => `completed`
3. validation 已返回且 reconciliation 仍 `pending` => `reconciling`
4. 有角色 `delivery_status = in_progress` => `in_progress`
5. 其余在 gate 已通过时 => `ready_to_start`

## Next Action Interface

当前 MVP 只输出这几类动作：

- `Fix artifact gates before dispatch`
- `Wait for <role> to complete <task_id>`
- `Dispatch <task_id> to <role>`
- `Generate follow-up tasks from validation deviations`
- `Advance to the next phase or next feature slice`
- `No ready tasks found; inspect runtime state for blockers`

## Reconciliation Decision Interface

当前只支持 3 个决策值：

- `advance`
- `fix_then_repeat`
- `pending`

`escalate` 仍然保留在架构层，但还不属于这版 MVP 的自动判断范围。

## Root Cause Consumption Interface

如果 `validation-report.json` 含有：

```json
{
  "root_cause": {
    "level": "framework_init"
  }
}
```

则 `orchestrator MVP` 在进入 `reconciling` 时，建议至少做两件事：

1. 把 `root_cause.level` 回写进 `reconciliation.json.source_root_cause_level`
2. 把命中的 `violated_rules` 汇总到 `reconciliation.json.source_rules`
3. 在生成 `Next action` 或 follow-up tasks 时，优先使用与该层级和规则类别一致的责任角色

如果报告没有 `root_cause`，MVP 可以继续退化到基于 `summary` 和 `deviations` 的默认判断。

## Coin Collection Status

截至 `2026-03-31`，`Coin Collection Round 01` 已验证这条接口链可以工作：

- 能正确读取当前工件
- 能跑三条 gate
- 能判断当前阶段为 `in_progress`
- 能输出下一步为等待 `architect`
- 能在 `--write` 模式回写运行态

## Smoke Test

当前 MVP 的最小回归命令是：

```bash
bash tools/test-orchestrate-feature-round.sh
```

它会验证 `Coin Collection Round 01` 的当前判断是否仍然稳定。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 orchestrator MVP 接口定义` | `Codex` |
| `2026-04-01` | `补充 reconciliation 对 root_cause.level 的消费约定` | `Codex` |
| `2026-04-01` | `补充 reconciliation 对 source_rules 的回写约定` | `Codex` |
