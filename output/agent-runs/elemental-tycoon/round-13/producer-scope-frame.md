# Elemental Tycoon Round 13 Producer Scope Frame

## Round Identity

- feature: `elemental-tycoon`
- round: `round-13`
- simulation_module_id: `module.screen_hud_compliance.v1`
- module_type: `ui`
- workflow_mode: `master_planned`

## Round Goal

把屏幕 HUD 从“可用”提升到“可验证合规”，确保 `Canvas + UGUI + Canvas Scaler + creator UI 避让` 在运行态可回读、可验证、可收口。

## In Scope

- HUD 结构与锚点规范化
- Canvas Scaler 参数冻结
- 关键字段与提示文案可读性回读
- validation / QA / reconciliation 四件套对齐

## Out Of Scope

- 新增经济玩法
- 新增战斗实体
- 重写输入路径
- 高保真视觉重构

## Must Follow Rules

- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`
- `DVR-RULE-SCENE-001`

## Risk Register

- Risk: HUD 改动引发世界空间提示语义混淆
  - Control: 明确屏幕 HUD 与 world-space 提示分层
- Risk: 只改视觉不回读字段
  - Control: 强制 `mcp_readback` 作为 blocking 验证
- Risk: round 越界扩展玩法
  - Control: producer 在 dispatch 前校验 must_not_change

## Dispatch Owner Order

1. `producer`
2. `architect`
3. `ui-art`
4. `unity-configurer`
5. `review-checker`
6. `qa-tester`
7. `orchestrator`
