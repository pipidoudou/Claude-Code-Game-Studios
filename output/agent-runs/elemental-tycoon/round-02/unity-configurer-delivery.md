# Elemental Tycoon Round 02 Unity Configurer Delivery

## Delivery Goal

推进 `et.r2.hud-wiring`，并把 round-02 需要的 HUD / prompt / reward-feedback anchor 一次性落进 Unity 场景，形成真实可回读的第一版前端反馈基线。

## Scene Reality Check

当前连接的 Unity Editor 打开场景为：

- `Assets/Scenes/SampleScene.unity`

执行前场景事实：

- `DouyinWorldRoot` 已存在
- `coin-collection` 样本对象仍在场景中
- `elemental-tycoon` 的 `ET_HUDRoot` 不存在
- 当前 Unity 工程里未检索到 `ElementHUDView` / `ElementalTycoonSystemRegister` 脚本资源

## Applied Scene Delta

本轮已在场景中创建或补齐：

- `ET_HUDRoot`
- `ET_HUDRoot/CurrencyText`
- `ET_HUDRoot/PrimaryElementText`
- `ET_HUDRoot/ObjectiveText`
- `ET_EconomyManagers`
- `ET_BaseRoot`
- `ET_BuildPads`
- `ET_BattleGate`
- `ET_PlayerSpawn`
- `ET_CoreCrystal`
- `ET_PrimaryExtractorPad`
- `ET_RefineryPad_A`
- `ET_BattleGate_Alpha`
- `ET_RewardPopupAnchor`
- `ET_BuildPromptAnchor`
- `ET_BattleGateLabelAnchor`

并已完成以下组件与绑定：

- `ET_HUDRoot`
  - `DouyinScript`
  - `ScriptAsset = ElementHUDView.lua`
- `ET_EconomyManagers`
  - `DouyinScript`
  - `ScriptAsset = ElementalTycoonSystemRegister.lua`
- `CurrencyText`
  - `TextMesh`
  - 默认文本 `Coins: 0`
- `PrimaryElementText`
  - `TextMesh`
  - 默认文本 `Element: 0`
- `ObjectiveText`
  - `TextMesh`
  - 默认文本 `Build the first extractor`
- `ET_RewardPopupAnchor`
  - `DouyinScript`
  - `ScriptAsset = RewardPopupView.lua`
  - `TextMesh`
  - 默认文本 `Reward ready`
- `ET_BuildPromptAnchor`
  - `DouyinScript`
  - `ScriptAsset = BuildPadPromptView.lua`
  - `TextMesh`
  - 默认文本 `Build your first extractor`
- `ET_BattleGateLabelAnchor`
  - `DouyinScript`
  - `ScriptAsset = BattleGateView.lua`
  - `TextMesh`
  - 默认文本 `Battle gate locked`
- `ET_PrimaryExtractorPad`
  - `DouyinScript`
  - `ScriptAsset = ExtractorPadView.lua`
  - `CapsuleCollider`
  - primitive placeholder geometry
- `ET_BattleGate_Alpha`
  - `DouyinScript`
  - `ScriptAsset = BattleGateView.lua`
  - `BoxCollider`
  - primitive placeholder geometry
- `ET_CoreCrystal`
  - primitive placeholder geometry
- `Assets/GamePlay/Prefabs/ElementalTycoon/`
  - `ET_CoreCrystal.prefab`
  - `ET_PrimaryExtractorPad.prefab`
  - `ET_BattleGate_Alpha.prefab`
- `Assets/GamePlay/Materials/`
  - `ET_CoreCrystal_Mat.mat`
  - `ET_ExtractorPad_Mat.mat`
  - `ET_BattleGate_Mat.mat`

## Current Readback Result

当前 `ET_HUDRoot` 已满足以下最小条件：

1. 对象已真实存在于场景中
2. 3 个核心 HUD 文本节点已落地
3. `DouyinScript` 已绑定到 `ElementHUDView`
4. 文本组件已具备最小可读默认值

当前 `ET_EconomyManagers` 已满足：

1. 对象已真实存在于场景中
2. `DouyinScript` 已绑定到 `ElementalTycoonSystemRegister`
3. 与 `CoinCollectionManagers` 分离，不再复用金币样例入口

当前第一批玩法实体已满足：

1. `ET_BaseRoot` / `ET_BuildPads` / `ET_BattleGate` 已进入场景
2. `ET_CoreCrystal` / `ET_PrimaryExtractorPad` / `ET_BattleGate_Alpha` 已具备可见 primitive 占位
3. `ET_PrimaryExtractorPad` 和 `ET_BattleGate_Alpha` 已绑定目标 Lua View
4. 核心实体 prefab 已创建，可作为后续替换和扩展基线

当前 `round-02` 的 3 个反馈 anchor 已满足：

1. 场景对象真实存在
2. `DouyinScript.ScriptAsset` 已分别绑定到目标 Lua view
3. `TextMesh` 已具备最小可读默认文案与颜色
4. 初始世界坐标已写入，可用于后续 playtest 可见性验证

当前仍未满足：

1. `CurrencyText` / `PrimaryElementText` / `ObjectiveText` 的真实 runtime 刷新还未经过 play-mode 验证
2. `ET_RewardPopupAnchor` 是否能在真实 battle reward 流程中按时显示/隐藏，还未经过调试工具验证
3. `ET_BuildPromptAnchor` / `ET_BattleGateLabelAnchor` 的位置与文案是否满足体验要求，还需要后续 UI / QA 调整
4. `ET_PrimaryExtractorPad` / `ET_BattleGate_Alpha` 当前仍是 primitive 占位，不是最终玩法表现

## Blocker

原始 blocker 已解除：

- 当前 Unity 工程已经存在 `ElementHUDView` 与 `ElementalTycoonSystemRegister` 资源
- `DouyinScript.ScriptAsset` 绑定已经完成

round-02 当前剩余的重点不再是“只有 UI、没有实体”，而是 runtime 收敛：

- 奖励反馈表现
- 文案可读性
- round-02 的实际 play-mode 验证

## Recommended Next Action

1. 进入 `qa-tester`，在调试工具里验证新实体是否可见、位置是否合理
2. 进入 `review-checker`，复核场景实体是否已把 contract 的缺口补齐
3. 进入 `technical-artist`，继续把 primitive 占位升级成更像元素工坊的占位形态

## Handoff

建议下一跳优先通知：

- `qa-tester`
- `review-checker`
- `technical-artist`

原因：

- round-02 已从“只有 HUD 和提示”推进到“可见实体 + HUD + 提示”的第一版，后续重点已转到 runtime 体验与占位表现升级
