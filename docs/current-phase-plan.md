# Current Phase Plan

## Phase

`Post-round-06 flagship baseline; opening round-07 from a stable dual-node economy loop`

来源：

- [docs/system-development-roadmap.md](/Users/_work/code/Claude-Code-Game-Studios/docs/system-development-roadmap.md)

## Current Objective

当前只聚焦一个目标：

`从已经稳定的 dual-node elemental-tycoon baseline 出发，继续推进旗舰样本，而不是反复回到旧 runtime blocker。`

这里说的“主验证对象”不是只补一套新文档，而是：

- 旗舰样本的设计与契约已就位
- 任务包、验证报告、reconciliation、runboard、dispatch pack 都能贯通
- `producer` 已进入主流程
- `coin-collection` 明确退到 smoke test 角色
- 后续真实 round 能围绕 `elemental-tycoon` 展开

## Why This Is The Right Focus

按照新路线图，当前最高优先级已经从“让最小样本能起跑”切换成：

1. 建立旗舰样本驱动的完整工作室闭环
2. 继续用规则和 checker 守住平台规范

`coin-collection` 已经证明最小链路可行，但它不足以验证：

- 生产协调
- 跨域 handoff
- 范围控制
- 复杂玩法下的 review / QA / reconciliation
- UI / 技术美术辅助的真实价值

所以当前最合理的推进方式是：

`保留 coin-collection 作为 smoke test，把系统主线切到 elemental-tycoon。`

## Current Assets Already In Place

当前已经具备：

- 分层规则体系：`P0 / role packs / feature contract / rule catalog`
- `rule_id` 贯穿 task pack / validation / reconciliation / orchestrator
- `coin-collection` 的完整样例链
- `tools/orchestrate-feature-round.sh`
- task pack / validation / project checker
- 关键角色入口与技能入口

这些能力现在足以支撑旗舰样本起步，不再需要继续围绕最小玩法打转。

## Remaining Work For Current Phase

当前阶段剩余工作应收敛成下面 4 项：

### 1. Protect The Stable Flagship Baseline

目标：

- 把已经验证通过的 extractor -> battle -> upgrade -> passive -> refinery baseline 视为稳定起点

完成标准：

- round-06 运行工件完整
- `context.md`、handoff、phase 文档都指向 round-06 事实版本
- 新线程不会继续从 round-02/03 的过期状态接手

### 2. Keep Pushing Rules Earlier Than Review

目标：

- 让更多规则在首次生成和 round gate 就被命中，而不是等 review/debug 才发现

完成标准：

- codegen playbook 已包含 generation-time hard constraints
- task pack 已携带更强的 `must_follow_rules`
- `check-douyin-vworld-project.sh` 能命中最小调试日志和 prefab shell contract
- `orchestrate-feature-round.sh` 已能运行 `project_rule_gate`

### 3. Open Round-07 With A Clear Producer Scope Decision

目标：

- 让 round-07 从稳定基线继续扩一个最小新切片，而不是一边做 scope 一边临时 debug

完成标准：

- 存在 `round-07/producer-scope-frame.md`
- 存在 `round-07/task-pack.json`
- 下一轮最小切片有清晰 in-scope / out-of-scope / exit criteria

### 4. Preserve Root-Cause Quality

目标：

- 后续 Unity / prefab 调试不要再只得到“模糊组态修复”，而要尽量留下可回放的实验链

完成标准：

- 关键结构调试写入 `snapshots/`
- round 级 validation 和 reconciliation 能显式区分：
  - 已验证事实
  - 未隔离到单字段的残余风险

## Out Of Scope For Current Phase

当前阶段先不做：

- 第二个大型旗舰样本
- 多人强联网经营玩法
- 高保真终版美术生产链
- 大规模 live-ops / 排行榜 / 社交主玩法

## Current Success Definition

当前阶段的当前判定应满足：

1. `elemental-tycoon` 仍是系统主样本
2. round-06 已完成并形成稳定 dual-node economy baseline
3. 文档、rules、checker、orchestrator gate 已对齐到这条现实状态
4. round-07 可以直接从 producer scope decision 开始

## Recommended Next Step

当前阶段最值得立刻做的，就是：

1. 保存 round-06 稳定版本并让其他线程能准确接手
2. 让 `producer` 打开 round-07 的最小新切片
3. 继续把更多高频规范前移到生成约束和 gate

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化当前阶段行动计划` | `Codex` |
| `2026-04-03` | `更新为 round-06 已完成、round-07 待开启的现实状态` | `Codex` |
