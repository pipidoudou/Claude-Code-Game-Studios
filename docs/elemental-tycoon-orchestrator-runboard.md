# Elemental Tycoon Orchestrator Runboard

## Purpose

这是给 `orchestrator` 和 `producer` 用的最短运行看板。

当前默认执行模式：

- `master_planned`（一次性上游定盘 + 单模块 round 执行）
- 模块派发模板见 [docs/elemental-tycoon-orchestrator-module-dispatch-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-orchestrator-module-dispatch-template.md)
- 模块能力地图见 [docs/elemental-tycoon-module-capability-map.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-module-capability-map.md)

## Current Pipeline Status

| Item | Status | Notes |
|------|------|------|
| GDD | ready | `design/gdd/elemental-tycoon.md` 已建立 |
| Contract | ready | 旗舰样本 contract 已建立 |
| Task Pack | ready | 文档版与 JSON 样例已建立 |
| Validation Template | ready | 文档版与 JSON 样例已建立 |
| Reconciliation Template | ready | follow-up 结构已建立 |
| Runtime Round 01 | ready | 首轮运行态目录已建立 |

## Required Gates

### Gate 1: Pre-Execution

```bash
bash tools/check-task-pack-alignment.sh \
  docs/elemental-tycoon-agent-task-pack.md \
  docs/examples/elemental-tycoon-task-pack-example.json
```

### Gate 2: Pre-Reconciliation

```bash
bash tools/check-validation-report-alignment.sh \
  docs/elemental-tycoon-validation-report.md \
  docs/examples/elemental-tycoon-validation-report-example.json
```

## Dispatch Sequence

| Order | Role | Task ID | Purpose | Wait For |
|------|------|------|------|------|
| 1 | `producer` | `et.r1.scope-frame` | 固定 scope、risk、handoff | 范围冻结 |
| 2 | `game-designer` | `et.r1.design-foundation` | 固定主路径 | 设计冻结 |
| 3 | `architect` | `et.r1.contract-freeze` | 冻结 contract | contract ready |
| 4 | `lua-programmer` | `et.r1.economy-building-lua` | 实现主循环 Lua | Lua 产物 |
| 5 | `unity-configurer` | `et.r1.unity-scene-wiring` | 完成场景接线 | MCP 回读 |
| 6 | `ui-art` | `et.r1.ui-hud` | 完成 HUD / 提示结构 | UI 方案 |
| 7 | `technical-artist` | `et.r1.placeholder-art-pass` | 占位资源与反馈 | 占位方案 |
| 8 | `review-checker` | `et.r1.validation` | 形成 validation report | validation |
| 9 | `qa-tester` | `et.r1.qa-playtest` | 输出 playtest / regression | QA report |
| 10 | `orchestrator` | `et.r1.reconciliation` | 生成下一轮任务 | follow-up tasks |

## Producer + Orchestrator Collaboration Rule

- `producer` 管范围、风险、阶段目标、handoff 节奏
- `orchestrator` 管 phase 判断、artifact 写回、下一轮任务生成
- 当出现“该不该扩内容”时，优先由 `producer` 判断
- 当出现“该先派谁”时，优先由 `orchestrator` 判断

## Current Recommendation

当前应默认围绕 `elemental-tycoon` 开始真实工作室 round，而不是继续把 `coin-collection` 当主线。

`coin-collection` 仍可用于：

- 快速检查 checker
- 快速检查 orchestrator
- 快速验证 Douyin VWorld 平台烟雾测试

## Blocking Rules

- gates 没过，不派发
- contract 与 task pack 不一致，不派发
- validation 没有 `root_cause` 和 `violated_rules`，不进入高质量 reconciliation
- QA 没有回答主路径问题，不宣布 playable round 完成
