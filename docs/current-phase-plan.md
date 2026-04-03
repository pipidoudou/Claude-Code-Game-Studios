# Current Phase Plan

## Phase

`Post-round-11 flagship baseline; shift from exploratory stage-pack rounds to near-production-prototype execution`

来源：

- [docs/system-development-roadmap.md](/Users/_work/code/Claude-Code-Game-Studios/docs/system-development-roadmap.md)
- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)

## Current Objective

当前只聚焦一个目标：

`在 round-11 已完成的基础上，停止用 round scope 继续承担主计划设计，转为执行 near-production-prototype 主计划。`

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

当前阶段剩余工作应收敛成下面 5 项：

### 1. Freeze The Master Product Path

目标：

- 把 near-production-prototype 的主路线冻结成上游主计划，而不是继续放在 round 里临场决定

完成标准：

- 存在 [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)
- 后续 round 只执行：
  - 战斗原型化
  - 场景与视觉产品化
  - 新手体验和信息设计产品化

### 2. Protect The Stable Flagship Baseline

目标：

- 把已经验证通过的 round-11 baseline 视为稳定起点

完成标准：

- `context.md`、handoff、phase 文档都指向 round-11 事实版本
- 新线程不会再从过期 baseline 接手

### 3. Keep Pushing Rules Earlier Than Review

目标：

- 让更多规则在首次生成和 round gate 就被命中，而不是等 review/debug 才发现

完成标准：

- codegen playbook 已包含 generation-time hard constraints
- task pack 已携带更强的 `must_follow_rules`
- `check-douyin-vworld-project.sh` 能命中最小调试日志和 prefab shell contract
- `orchestrate-feature-round.sh` 已能运行 `project_rule_gate`

### 4. Keep Scene / Visual / Info Design Upstream

目标：

- 不再只让 layout 提前，而是把战斗体验、场景视觉、信息设计都提升为上游设计输入

完成标准：

- 后续阶段包默认需要：
  - combat-experience-pack
  - scene-visual-pack
  - onboarding-information-pack
- `ui-art` 与 `technical-artist` 不再只在实现阶段出力

### 5. Preserve Root-Cause Quality

目标：

- 把当前已经验证过的稳定模式真正前移成模板和默认工作方式

完成标准：

- 存在 [docs/flagship-speedup-package.md](/Users/_work/code/Claude-Code-Game-Studios/docs/flagship-speedup-package.md)
- 存在 [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)
- 关键角色入口、handoff、context 都引用这两份文档

## Out Of Scope For Current Phase

当前阶段先不做：

- 第二个大型旗舰样本
- 多人强联网经营玩法
- 高保真终版美术生产链
- 大规模 live-ops / 排行榜 / 社交主玩法

## Current Success Definition

当前阶段的当前判定应满足：

1. `elemental-tycoon` 仍是系统主样本
2. round-11 已完成并形成稳定攻击驱动经营回流 baseline
3. near-production-prototype 主计划已建立
4. 后续 round 不再临场决定主产品方向
5. 设计前置工件继续前移，而不是只在运行调试中补

## Recommended Next Step

当前阶段最值得立刻做的，就是：

1. 用主计划 v2 冻结后续产品路线
2. 打开 `round-12` 作为 combat prototype stage pack
3. 继续把场景 / 视觉 / 信息设计变成上游刚性输入
4. 保持规则、gate、runtime diagnostics 前移

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化当前阶段行动计划` | `Codex` |
| `2026-04-03` | `更新为 round-06 已完成、round-07 待开启的现实状态` | `Codex` |
| `2026-04-03` | `更新为 round-07 已完成、round-08 待开启的现实状态` | `Codex` |
| `2026-04-03` | `更新为 round-08 已完成，并引入提速改造包和 playable stage-pack 粒度` | `Codex` |
| `2026-04-03` | `补入空间布局设计为后续扩张 round 的硬前置` | `Codex` |
| `2026-04-03` | `切换到 near-production-prototype 主计划，并停止让 round scope 承担主产品设计` | `Codex` |
