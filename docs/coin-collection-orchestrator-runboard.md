# Coin Collection Orchestrator Runboard

## Purpose

这份文档是给 `orchestrator` 用的最短运行看板。

它不替代契约、任务包或 dispatch pack，而是把当前最关键的推进信息压缩成：

- 现在在哪个阶段
- 哪个 gate 必须先过
- 当前该派谁
- 派完之后等谁
- 下一跳是什么

## Current Pipeline Status

| Item | Status | Notes |
|------|------|------|
| Requirement | ready | `CoinCollection-GDD.md` 已存在 |
| Contract | ready | `Coin Collection` 契约已建立 |
| Task Pack | ready | 文档版与 JSON 版已对齐 |
| Validation Report | ready | 文档版与 JSON 版已对齐 |
| Dispatch Pack | ready | 可直接给各角色派发 |
| Artifact Gates | ready | 两条 gate 已可运行 |

## Required Gates

### Gate 1: Pre-Execution

```bash
bash tools/check-task-pack-alignment.sh \
  docs/coin-collection-agent-task-pack.md \
  docs/examples/coin-collection-task-pack-example.json
```

### Gate 2: Pre-Reconciliation

```bash
bash tools/check-validation-report-alignment.sh \
  docs/coin-collection-validation-report.md \
  docs/examples/coin-collection-validation-report-example.json
```

### Unified Gate

```bash
bash tools/check-coin-collection-artifacts.sh
```

当前建议：

- 每次准备真正派发前，先跑 unified gate

## Dispatch Sequence

| Order | Role | Task ID | Purpose | Wait For |
|------|------|------|------|------|
| 1 | `architect` | `coin.t1.contract-freeze` | 固定 Phase 1 契约 | 契约完成 |
| 2 | `lua-programmer` | `coin.t2.lua-scaffold` | 生成 Lua 脚手架 | Lua 产物 |
| 3 | `unity-configurer` | `coin.t3.unity-scene-wiring` | 完成场景接线 | MCP 可回读对象 |
| 4 | `ui-art` | `coin.t4.ui-placeholder` | 提供 UI 占位方案 | UI 占位结果 |
| 5 | `review-checker` | `coin.t5.validation` | 汇总验证结果 | 验证报告 |
| 6 | `architect` | `coin.t6.reconciliation` | 更新契约与下一轮任务 | 下一轮任务草案 |
| 7 | `orchestrator` | `reconcile-next` | 判断继续、修正还是升级 | 下一轮推进决策 |

当前额外要求：

- `review-checker` 的验证输出尽量包含 `root_cause`
- `architect` / `orchestrator` 在第 6、7 步显式读取 `source_report.root_cause.level`

## What To Dispatch Now

如果当前是第一次按这套系统推进 `Coin Collection`，建议从这里开始：

1. 跑 unified gate
2. 派发 `D1 Architect`
3. 再按顺序派发 `D2`、`D3`、`D4`
4. 等 `review-checker` 形成验证报告
5. 进入 reconciliation

如果验证报告已经明确 `framework_init / unity_config / register_ioc / business_logic`，follow-up 默认先按这一层分派，再看 symptom。

## Blocking Rules

下面这些情况不建议继续推进：

- unified gate 没过
- 契约和任务包不一致
- 验证报告和 JSON 样例不一致
- 执行结果已经改了命名，但契约没更新

## Escalation Rules

下面这些情况应由 `orchestrator` 升级给用户，而不是自动推进：

- 需要改核心命名
- 需要缩减或扩大玩法范围
- 需要改变契约里的模块边界
- 自动化结果与用户目标明显冲突

## Next Step Decision Table

| Situation | Orchestrator Action |
|------|------|
| 所有 gate 通过，尚未派发 | 开始按顺序派发 |
| 派发后收到通过的验证报告 | 进入下一阶段或下一 slice；如 `root_cause = unknown`，可作为运行态记录保留 |
| 派发后收到 `concerns` | 先看 `root_cause.level`，再生成低风险修正任务 |
| 派发后收到 `fail` | 先看 `root_cause.level`，再修阻断项并复验 |
| gate 没过 | 先修工件分叉，不派执行任务 |

## Operator Commands

### Run Orchestrator MVP

```bash
bash tools/orchestrate-feature-round.sh coin-collection round-01
bash tools/orchestrate-feature-round.sh coin-collection round-01 --write
```

### Check Artifact Health

```bash
bash tools/check-coin-collection-artifacts.sh
```

### Check Task Pack Only

```bash
bash tools/check-task-pack-alignment.sh \
  docs/coin-collection-agent-task-pack.md \
  docs/examples/coin-collection-task-pack-example.json
```

### Check Validation Report Only

```bash
bash tools/check-validation-report-alignment.sh \
  docs/coin-collection-validation-report.md \
  docs/examples/coin-collection-validation-report-example.json
```

## Relationship To Other Docs

- 契约见 [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- 任务包见 [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)
- 派发包见 [docs/coin-collection-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-dispatch-pack.md)
- 工件索引见 [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection 的 orchestrator 运行看板` | `Codex` |
| `2026-04-01` | `补充 runboard 对 root_cause 分层的消费要求` | `Codex` |
