# Coin Collection Capability Target

## Purpose

这份文档把 `Coin Collection` 映射成当前系统的能力验证目标。

目标不是单纯推进 `Coin Collection` 功能，而是借它判断：

`当前这些 Agent 是否已经具备开发抖音虚拟世界小游戏的关键能力`

## Capability Targets For Round 01

Round 01 不要求完整做完游戏，但至少要验证下面这些能力：

### 1. Architect Capability

应证明：

- 能稳定维护 `Coin Collection` 契约
- 能把验证偏差回写成下一轮任务

### 2. Lua Programmer Capability

应证明：

- 能基于契约写出最小 Lua 脚手架
- 生成结果尽量符合当前 checker 规则

### 3. Unity Configurer Capability

应证明：

- 能按契约在 `SampleScene` 中完成最小场景接线
- 结果可被 Unity MCP 回读验证

### 4. UI Art Capability

应证明：

- 能提供可被消费的最小 UI 占位方案
- 不会脱离契约单独发明命名

### 5. Review Checker Capability

应证明：

- 能把 Lua + Unity 的结果汇总成结构化验证报告
- 能抽出偏差而不是只给口头评价

### 6. Orchestrator Capability

应证明：

- 能让工件链进入真实执行
- 能在结果回来后决定 `advance / fix_then_repeat / escalate`

## What Round 01 Should Prove

如果 Round 01 跑通，最重要的证明不是“金币系统已经完整可玩”，而是：

- Agent 不只是会讨论
- Agent 不只是会写文档
- Agent 已经开始具备开发游戏的真实执行能力

## Failure Interpretation

如果 Round 01 没跑通，不应直接理解成“Coin Collection 失败”。

更准确的解读应该是：

- 哪个 Agent 能力还不够
- 哪一层工件对执行支持还不够
- 哪些规范约束还没被内化进执行链

## Next Step

因此接下来的推进重点应当是：

- 不断追问“哪个 Agent 还缺能力”
- 而不是只追问“还缺哪份文档”

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection 的能力验证目标` | `Codex` |
