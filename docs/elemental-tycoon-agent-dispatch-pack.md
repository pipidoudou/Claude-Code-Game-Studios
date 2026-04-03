# Elemental Tycoon Agent Dispatch Pack

## Purpose

这份文档把旗舰样本首轮任务压缩成可直接投递给各角色的执行简报。

## Shared Context

- Feature: `Elemental Tycoon`
- Round: `round-01`
- GDD: [design/gdd/elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md)
- Contract: [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md)
- Task Pack: [docs/elemental-tycoon-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-agent-task-pack.md)
- Structured Task Pack: [docs/examples/elemental-tycoon-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/elemental-tycoon-task-pack-example.json)

## Dispatch Order

1. `producer`
2. `game-designer`
3. `architect`
4. `lua-programmer`
5. `unity-configurer`
6. `ui-art`
7. `technical-artist`
8. `review-checker`
9. `qa-tester`
10. `orchestrator`

## D1 Producer

- `task_id`: `et.r1.scope-frame`
- 目标：固定 Round 01 目标、scope 边界、风险与 handoff 节奏
- Must Not Change:
  - 不拍板玩法细节
  - 不写代码或改场景
- Handoff:
  - `game-designer`
  - `architect`
  - `orchestrator`

## D2 Game Designer

- `task_id`: `et.r1.design-foundation`
- 目标：固定首轮主路径与经营/战斗关系
- Must Not Change:
  - 不扩多人社交主玩法
  - 不做架构决定
- Handoff:
  - `architect`
  - `producer`

## D3 Architect

- `task_id`: `et.r1.contract-freeze`
- 目标：冻结 Lua、Unity、UI、战斗和验证边界
- Must Not Change:
  - 不直接改场景
  - 不直接写 Lua
- Handoff:
  - `lua-programmer`
  - `unity-configurer`
  - `ui-art`
  - `technical-artist`

## D4 Lua Programmer

- `task_id`: `et.r1.economy-building-lua`
- 目标：实现首轮经济 / 建造 / 奖励回流 Lua 主循环
- Must Not Change:
  - 不补 SDK / 框架 fallback
  - 不改契约外场景对象
- Handoff:
  - `review-checker`
  - `unity-configurer`

## D5 Unity Configurer

- `task_id`: `et.r1.unity-scene-wiring`
- 目标：搭建基地、建造位、战斗入口、HUDRoot 和关键脚本接线
- Must Not Change:
  - 不扩展无关玩法对象
  - 不重命名 contract 中的对象
- Handoff:
  - `review-checker`
  - `qa-tester`

## D6 UI Art

- `task_id`: `et.r1.ui-hud`
- 目标：定义 HUD 和世界空间 UI 的最小可读结构
- Must Not Change:
  - 不重写经济规则
  - 不引入高保真终版美术要求
- Handoff:
  - `unity-configurer`
  - `technical-artist`
  - `review-checker`

## D7 Technical Artist

- `task_id`: `et.r1.placeholder-art-pass`
- 目标：提供 AI 占位资源和反馈策略
- Must Not Change:
  - 不改玩法边界
  - 不额外扩内容量
- Handoff:
  - `unity-configurer`
  - `qa-tester`

## D8 Review Checker

- `task_id`: `et.r1.validation`
- 目标：输出规则、结构、功能、主路径的 validation report
- Must Not Change:
  - 不直接修问题
- Handoff:
  - `qa-tester`
  - `producer`
  - `orchestrator`

## D9 QA Tester

- `task_id`: `et.r1.qa-playtest`
- 目标：围绕完整玩家路径输出 playtest 和回归结论
- Must Not Change:
  - 不修 bug
- Handoff:
  - `producer`
  - `orchestrator`
  - `architect`

## D10 Orchestrator

- `task_id`: `et.r1.reconciliation`
- 目标：基于 validation + QA 生成下一轮 follow-up tasks
- Must Not Change:
  - 不扩大 scope
- Handoff:
  - `producer`
  - `architect`
  - `lua-programmer`
  - `unity-configurer`
