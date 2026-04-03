# Elemental Tycoon Round 15 Producer Scope Frame

## Round Identity

- feature: `elemental-tycoon`
- round: `round-15`
- simulation_module_id: `module.art_placeholder_replacement.v1`
- module_type: `art_pipeline`
- workflow_mode: `master_planned`

## Round Goal

完成“占位美术替换”的最小可运行演练：在不改 root 命名、挂点和玩法链路的前提下，让关键战斗区域对象出现新的可见占位造型，并可通过运行态快速判断替换是否成功。

## In Scope

- `ET_CombatArena_F`、`ET_ElementalSentinel_F` 的占位视觉替换
- 保持 root 对象命名和层级边界不变
- 以 `ArtPlaceholderSlot` 作为可替换边界
- 输出待运行验证的 QA 检查清单

## Out Of Scope

- 新增战斗玩法逻辑
- 新增网络同步逻辑
- 大规模材质/特效系统接入
- 变更 SDK / 框架源码

## Must Follow Rules

- `DVR-RULE-SCENE-001`
- `DVR-RULE-MCP-REF-001`
- `DVR-RULE-MCP-REF-002`

## Risk Register

- Risk: 占位替换误改 root 结构导致脚本挂点失效
  - Control: 只在 `ArtPlaceholderSlot` 子层替换视觉
- Risk: MCP 参数引用方式错误导致操作失败
  - Control: 统一使用结构化引用或 `script_execute` 回读流程
- Risk: 美术替换影响已有运行路径可见性
  - Control: 本轮先做两处对象最小替换并等待运行态验证

## Dispatch Owner Order

1. `producer`
2. `architect`
3. `technical-artist`
4. `unity-configurer`
5. `review-checker`
6. `qa-tester`
7. `orchestrator`
