# Round 01 Launch Checklist

## Purpose

这份清单用于让 `orchestrator` 正式启动 `Coin Collection` 的第一轮真实派发。

目标是：

- 不再只是“已经 ready”
- 而是有一份可以直接照着执行的最短启动清单

## Launch Preconditions

启动前先确认：

- [x] [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md) 已存在
- [x] [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md) 已存在
- [x] [docs/coin-collection-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-dispatch-pack.md) 已存在
- [x] [docs/coin-collection-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-orchestrator-runboard.md) 已存在
- [x] [docs/archive/coin-history/coin-collection-round-01-execution-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-history/coin-collection-round-01-execution-pack.md) 已存在
- [x] [docs/archive/coin-round-01/round-01-criteria.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-round-01/round-01-criteria.md) 已存在

## Launch Gate

先运行：

```bash
bash tools/check-coin-collection-artifacts.sh
```

如果未通过：

- 停止启动
- 先修 gate 暴露的问题

## Launch Sequence

### Step 1

宣布：

- `Round 01 started`

并同步更新运行态：

- [output/agent-runs/coin-collection/round-01/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/status.json)
- [output/agent-runs/coin-collection/round-01/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-01/run-log.md)

### Step 2

首先派发：

- `coin.t1.contract-freeze` -> `architect`

### Step 3

在 `architect` 完成后，再顺序进入：

- `coin.t2.lua-scaffold` -> `lua-programmer`
- `coin.t3.unity-scene-wiring` -> `unity-configurer`
- `coin.t4.ui-placeholder` -> `ui-art`

### Step 4

等前置执行结果回来后，再派发：

- `coin.t5.validation` -> `review-checker`

### Step 5

验证报告生成后，进入：

- `coin.t6.reconciliation` -> `architect`

进入这一步前，优先确认：

- 验证报告是否已经给出 `root_cause.level`
- 如果给出，follow-up 是否按该层级而不是 symptom 分派

### Step 6

最后由：

- `orchestrator`

根据 reconciliation 结果判断：

- `advance`
- `fix_then_repeat`
- `escalate`

如果 `reconciliation.json` 已写入 `source_root_cause_level` 与 `root_cause_applied`，应把它们视为正式派发输入。

## Minimum Recordkeeping

启动后至少要同步更新：

- `status.json.status`
- `status.json.dispatch.*`
- `run-log.md` 中的 dispatch summary

## Launch Success Signal

如果下面两件事都发生，就说明真正启动成功：

1. 第一项真实任务已被派发
2. 运行态文件已从“ready to start”进入“in progress”

## Relationship To Other Docs

- 运行看板见 [docs/coin-collection-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-orchestrator-runboard.md)
- 执行跟踪见 [docs/archive/coin-round-01/round-01-execution-tracking.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-round-01/round-01-execution-tracking.md)
- 启动与完成标准见 [docs/archive/coin-round-01/round-01-criteria.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/coin-round-01/round-01-criteria.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Round 01 启动清单` | `Codex` |
| `2026-04-01` | `补充 reconciliation 对 root_cause 的消费要求` | `Codex` |
