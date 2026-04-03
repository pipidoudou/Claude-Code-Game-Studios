# Elemental Tycoon Round 14 Producer Scope Frame

## Round Identity

- feature: `elemental-tycoon`
- round: `round-14`
- simulation_module_id: `module.worldspace_readability.v1`
- module_type: `ui`
- workflow_mode: `master_planned`

## Round Goal

建立世界空间提示可读性基线，确保提示文本在默认地面与中距离观察下可读，并明确“根对象交互壳不做 scale pulse，视觉反馈放在子节点”的实现边界。

## In Scope

- 世界空间提示文本与背景对比度规范
- 提示锚点高度与距离基线
- root / visual 分层，避免 root 交互壳 scale 动画
- validation / QA / reconciliation 四件套对齐

## Out Of Scope

- 新增 HUD 功能
- 新增经济或战斗玩法逻辑
- 动态网络同步扩展
- 高保真特效制作

## Must Follow Rules

- `DVR-RULE-SAMPLE-002`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-SCENE-001`

## Risk Register

- Risk: 文本在灰色地面或背光方向对比不足
  - Control: 强制文字浅色 + 深色底板双层策略
- Risk: 在交互 root 上直接做视觉缩放
  - Control: 固定 root scale，反馈节点下沉到 `WorldPrompt` 子层
- Risk: round 越界改动 HUD 既有结构
  - Control: 本轮禁止触碰 `ET_HUDRoot` 主链

## Dispatch Owner Order

1. `producer`
2. `architect`
3. `ui-art`
4. `technical-artist`
5. `unity-configurer`
6. `review-checker`
7. `qa-tester`
8. `orchestrator`
