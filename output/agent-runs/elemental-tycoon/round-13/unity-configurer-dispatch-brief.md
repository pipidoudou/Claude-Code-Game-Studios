# Round 13 Unity Configurer Dispatch Brief

## Task

- task_id: `et.r13.hud.unity-wiring`
- module: `module.screen_hud_compliance.v1`
- objective: 完成 HUD 场景接线与 MCP 回读证据

## Required Inputs

- [ui-hud-layout-note.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/ui-hud-layout-note.md)
- [architect-contract-delta-note.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/architect-contract-delta-note.md)
- [elemental-tycoon-simulation-master-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-simulation-master-contract.md)

## Must Follow Rules

- `DVR-RULE-SCENE-001`
- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`

## Delivery File (must write)

- `output/agent-runs/elemental-tycoon/round-13/unity-configurer-delivery.md`

## Delivery Must Include

1. HUD Canvas 结构与层级说明
2. Canvas Scaler 参数与参考分辨率
3. 锚点和安全区策略
4. MCP 回读证据（对象/组件/关键字段）
5. 与 world-space 提示分层的确认

## Completion Criteria

- 关键字段回读证据完整
- 不越界修改非 HUD 模块对象
- 可直接交给 `review-checker` 生成 validation
