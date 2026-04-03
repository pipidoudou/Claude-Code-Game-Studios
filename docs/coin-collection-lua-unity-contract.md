# Coin Collection Lua-Unity 对接契约

## Basic Info

| Field | Value |
|------|------|
| Project | `TEST-Codex-01` |
| Scene | `Assets/Scenes/SampleScene.unity` |
| Feature / System | `Coin Collection` |
| Owner | `Codex + ai-game-developer MCP` |
| Status | `phase1_runtime-player-aware` |

## Source

- GDD: `/Users/tiger/Desktop/CoinCollection-GDD.md`
- 基础场景样本: [docs/archive/baselines/test-codex-01-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/baselines/test-codex-01-lua-unity-contract.md)
- Unity 配置标准: [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)

## Gameplay Goal

目标是实现一个最小可玩的金币收集玩法：

- 玩家控制小火人进入金币触发区
- 触发后该玩家金币数 `+1`
- 该金币立即隐藏，避免重复收集
- 玩家头顶 UI 实时显示当前金币数量
- 收集时可以触发特效和音效

首轮交付范围只做：

- 单种金币
- 单个或少量场景金币点位
- 单人视角下能完整跑通收集和显示
- 玩家私有金币计数

当前不做：

- 金币消费
- 排行榜
- 多种货币
- 复杂任务系统

## Feature Slice Plan

### Phase 1

最小闭环：

- 场景里放置金币触发物
- 玩家进入触发区后金币数 `+1`
- 金币对象隐藏
- 玩家头顶 UI 刷新金币数

### Phase 2

表现增强：

- 金币旋转动画
- 收集粒子特效
- 收集音效
- UI `+1` 飘字或数字缩放

## Round 01 Freeze Decisions

本轮 `architect` 已冻结下面这些 `Phase 1` 决策，后续执行 Agent 不应擅自改动：

- `CoinCollectionManagers` 作为系统注册容器名称固定
- `Coin_001` 作为首个金币样本对象名称固定
- `CoinCollectionSystem / CoinCollectionModel / CoinTriggerView / CoinBillboardView / CoinCollectionSystemRegister` 作为第一轮 Lua 模块名固定
- `CoinChanged` 作为 UI 刷新事件名固定
- 第一轮只做静态场景金币，不强制引入 `NetSpawn`
- 第一轮 UI 只要求最小头顶金币数展示，不引入复杂美术依赖

如果后面需要改这些名字或边界，应先进入 reconciliation，而不是在实现阶段直接漂移。

## Scene Contract

### Required Scene Objects

| Object | Required | Responsibility | Notes |
|------|------|------|------|
| `DouyinWorldRoot` | yes | 官方运行时入口 | 已存在 |
| `游戏框架` | yes | 官方 Lua 框架对象 | 已存在 |
| `Plane` | yes | 基础地面 | 已存在 |
| `CoinCollectionManagers` | yes | 挂系统注册脚本的容器 | 新增 |
| `CoinSpawnPoints` | recommended | 管理场景金币实例 | 可选容器 |
| `Coin_001` | yes | 金币触发物 | 首个可用样例 |
| `CoinBillboard` | recommended | 头顶金币数占位 UI | 可作为占位对象或 prefab |

### Hierarchy Sketch

```text
DouyinWorldRoot
游戏框架
Plane
CoinCollectionManagers
Coin_001
CoinBillboard
```

### Unity Component Binding

| Object | Component | Key Fields | Expected Value |
|------|------|------|------|
| `DouyinWorldRoot` | `DouyinScriptLoader` | `CustomScriptsPath` | `Assets/GamePlay` |
| `DouyinWorldRoot` | `DouyinWorldRoot` | `NetSpawnObjectAsset` | `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset` |
| `CoinCollectionManagers` | `DouyinScript` | `Script Path` | `Assets/GamePlay/Scripts/System/CoinCollectionSystemRegister.lua` |
| `Coin_001` | `Collider` | `Is Trigger` | `true` |
| `Coin_001` | `Rigidbody` | `isKinematic / useGravity` | `true / false` |
| `Coin_001` | `SphereCollider` | `radius` | `贴近金币可视大小，不允许显著大于模型` |
| `Coin_001` | `DouyinScript` | `Script Path` | `Assets/GamePlay/Scripts/View/CoinTriggerView.lua` |
| `CoinBillboard` | `DouyinScript` | `Script Path` | `Assets/GamePlay/Scripts/View/CoinBillboardView.lua` |
| `CoinBillboard` | `TextMesh` | `text` | `Coins: 0` |
| `CoinBillboard` | `TextMesh` | `color` | `亮色，高对比背景下可读` |

说明：

- `Coin_001` 可以先用简单 primitive 或占位模型承载
- 如果后面要把金币做成 prefab，命名保持 `CoinPickup` 或 `Coin_001` 这一套规范，不要临时改名
- `CoinBillboard` 可以先作为独立占位对象存在，但正式运行时应绑定到当前玩家 `Actor`，而不是依赖手动摆放的场景玩家样本
- `DouyinScriptLoader.CustomScriptsPath` 不能只看 Inspector，要以 MCP 回读或场景文件 override 为准

## Resource Contract

### Prefabs / Assets

| Resource | Type | Used By | Naming Contract | Notes |
|------|------|------|------|------|
| `Assets/GamePlay/TestCodex01/Prefabs/CoinPickup.prefab` | `Prefab` | `Scene / Lua` | `CoinPickup` | 后续推荐沉淀成 prefab |
| `Assets/GamePlay/TestCodex01/Effects/CoinCollectEffect.prefab` | `Prefab` | `Lua / Scene` | `CoinCollectEffect` | Phase 2 |
| `Assets/GamePlay/TestCodex01/UI/CoinBillboard.prefab` | `Prefab` | `Lua / UI` | `CoinBillboard` | 玩家头顶 UI，Phase 1 或 2 |
| `Assets/GamePlay/TestCodex01/Audio/CoinCollect.wav` | `Audio` | `Lua / Scene` | `CoinCollect` | Phase 2 |

### NetSpawn Contract

首轮不强制金币使用 `NetSpawn`。

只有在“金币动态生成”或“玩家头顶 UI 需要网络对象化”时，才把对象纳入 `NetSpawnObjects.asset`。

这意味着第一版可以先按“场景静态对象 + 本地脚本逻辑”实现，降低联调成本。

## Lua Contract

### Entry And Modules

| File | Required | Responsibility | Notes |
|------|------|------|------|
| `Assets/GamePlay/index.lua` | yes | 项目入口 | 保持最小入口 |
| `Assets/GamePlay/Scripts/System/CoinCollectionSystem.lua` | yes | 玩家金币计数与玩法入口 | 核心系统 |
| `Assets/GamePlay/Scripts/System/CoinCollectionSystemRegister.lua` | yes | IOC 注册入口 | 挂在 `CoinCollectionManagers` |
| `Assets/GamePlay/Scripts/Model/CoinCollectionModel.lua` | yes | 存储玩家金币数据 | 每玩家独立计数 |
| `Assets/GamePlay/Scripts/View/CoinTriggerView.lua` | yes | 金币触发物行为 | 处理触发和隐藏 |
| `Assets/GamePlay/Scripts/View/CoinBillboardView.lua` | yes | 头顶 UI 表现 | 跟随玩家并显示数量 |
| `Assets/GamePlay/Scripts/Config/CoinCollectionConfig.lua` | recommended | 金币初值、点位或配置 | 可先简化 |

### Entry Constraint

`Assets/GamePlay/index.lua` 在这个 feature 中仍应遵循官方最小入口：

```lua
require "DouyinGameplayLuaFramework.Scripts.index"
```

说明：

- 不要在 feature 实现阶段把 `index.lua` 改造成自定义 bootstrap
- 不要为了掩盖运行时错误，在这里补 `IOCContainer` 兜底或手写 `GetSys/GetMol` fallback
- 如果运行时出现 `GetSys` / `GetMol` 为 `nil`，应优先回到框架初始化链和 Unity 配置排查

### Module Responsibilities

| Module | Type | Depends On | Produces | Unity Dependency |
|------|------|------|------|------|
| `Scripts/System/CoinCollectionSystem.lua` | `System` | `CoinCollectionModel` | 处理金币增加和事件派发 | `CoinTriggerView`、`CoinBillboardView` |
| `Scripts/Model/CoinCollectionModel.lua` | `Model` | `BaseModelData` | 每玩家金币数 | 键应面向 `Player` 身份 |
| `Scripts/View/CoinTriggerView.lua` | `View` | `CoinCollectionSystem` | 金币触发、隐藏自身 | `Coin_001` 或 `CoinPickup` |
| `Scripts/View/CoinBillboardView.lua` | `View` | `CoinCollectionSystem` | 头顶 UI 更新和动画 | 运行时绑定到当前 `Actor` |
| `Scripts/System/CoinCollectionSystemRegister.lua` | `Register` | `IOC` | 系统注册 | `CoinCollectionManagers` |

### Runtime Flow

```text
玩家进入金币触发区
-> CoinTriggerView 识别触发
-> CoinCollectionSystem 请求为该玩家加金币
-> CoinCollectionModel 更新该玩家金币数
-> System 派发金币变化事件
-> CoinBillboardView 更新头顶 UI
-> CoinTriggerView 隐藏金币对象
```

### Lifecycle Notes

- `CoinCollectionSystemRegister` 只负责注册，不承载业务逻辑
- `CoinCollectionSystem.__init()` 必须调用 `BaseSystem.__init(self)`
- `CoinCollectionModel.__init()` 必须调用 `BaseModelData.__init(self, ...)`
- 事件监听必须在 `OnDestroy()` 中解绑
- 如果使用 `GetSys / GetMol / GetMod`，必须显式判空
- `GetSys / GetMol` 在这里应被视为框架 IOC 提供的全局方法；若它们本身为 `nil`，先查框架入口、脚本路径与初始化链，不要先给业务模块加 fallback
- 如果收集逻辑依赖网络出生或玩家对象就绪，再考虑放到 `OnNetSpawned()`
- 玩家相关初始化不能只依赖 `OnPlayerJoined()`，要同时考虑 `OnActorSpawned()` / `OnActorOperationChanged()`
- `EvtMsgSystem` listener 必须按 `function(eventName, data)` 或 `function(eventName, ...)` 取参
- `EvtMsgSystem:Off(...)` 必须显式传事件名与 listener
- 对 `CoinBillboardView` 这类网络运行时 View，要允许“场景只有一个绑定，但运行时存在多个脚本上下文”的情况；只有拿到有效 `self.gameObject` / `TextMesh` 的实例才允许注册监听
- 对 `CoinTriggerView` / `CoinBillboardView`，优先在 `Awake()` 缓存 `Renderer`、`Collider`、`TextMesh` 等关键组件，不要长期依赖裸全局 `gameObject`

## Player Data Contract

| Data | Scope | Owner | Default | Notes |
|------|------|------|------|------|
| `coinCount` | per-player | `CoinCollectionModel` | `0` | 不得作为全局共享单值 |

约束：

- 金币数据必须按玩家隔离
- 不允许把所有玩家共用一个总金币值当成正式实现
- UI 更新时必须依据“当前玩家”读取金币数
- 运行时显示跟随应绑定到该玩家当前 `Actor`，而不是手动摆放的场景玩家样本

## UI / Animation / Model Dependency Contract

### UI Contract

| UI Element | Source | Triggered By | Data Source | Notes |
|------|------|------|------|------|
| `CoinBillboard` | `Prefab / World UI` | 玩家金币变化事件 | `CoinCollectionModel.coinCount` | 显示在头顶 |
| `CoinDeltaText` | `CoinBillboard` 子节点 | 收集金币 | `+1` | Phase 2，可选 |

UI 约束：

- UI 必须跟随玩家移动
- UI 必须保持在角色头顶上方
- UI 应尽量面向摄像机
- 数值显示要能实时刷新
- 正式实现里，“玩家头顶”应理解为当前 `Actor` 的骨骼或挂点，而不是场景静态玩家 prefab

### Animation Contract

| Animation | Bound Object | Triggered By | Lua Hook Needed | Notes |
|------|------|------|------|------|
| `CoinIdleRotate` | `Coin_001 / CoinPickup` | 常驻 | no | 可先用 Unity 动画或简单旋转脚本 |
| `CoinCollectPop` | `CoinBillboard` | 金币增加时 | yes | 数字缩放或飘字 |

### Art / Model Contract

| Asset | Placeholder Allowed | Final Owner | Lua Reference Needed | Unity Reference Needed |
|------|------|------|------|------|
| 金币模型 | yes | 美术或程序占位 | no | yes |
| 金币图标 | yes | UI | yes | yes |
| 头顶 UI prefab | yes | UI / 程序 | yes | yes |
| 粒子特效 | yes | 特效 | optional | yes |

## Naming And Reference Contract

| Kind | Canonical Name | Used In Lua | Used In Unity | Notes |
|------|------|------|------|------|
| System | `CoinCollectionSystem` | yes | no | 核心玩法系统 |
| Model | `CoinCollectionModel` | yes | no | 玩家金币数据 |
| Register | `CoinCollectionSystemRegister` | yes | yes | 挂在场景管理对象 |
| View | `CoinTriggerView` | yes | yes | 挂在金币对象 |
| View | `CoinBillboardView` | yes | yes | 挂在头顶 UI 对象 |
| Scene Object | `CoinCollectionManagers` | no | yes | 系统注册容器 |
| Scene Object | `Coin_001` | optional | yes | 第一枚金币 |
| Prefab | `CoinPickup` | yes | yes | 后续金币 prefab 统一名 |
| Event | `CoinChanged` | yes | optional | UI 刷新事件 |

## Validation Plan

### Auto-Checkable

- `index.lua` 保持框架入口完整
- `index.lua` 不直接 require `Register`
- `CoinCollectionSystemRegister.lua` 使用正确 Register 形态
- `CoinCollectionSystem.__init()` 是否调用 `BaseSystem.__init(self)`
- `CoinCollectionModel.__init()` 是否调用 `BaseModelData.__init(self, ...)`
- 监听是否有 teardown
- `GetSys / GetMol / GetMod` 是否存在明显未判空直接使用

### MCP Read-Back

- 场景是否存在 `CoinCollectionManagers`
- `CoinCollectionManagers` 是否挂 `DouyinScript`
- `Coin_001` 是否存在 Collider 且 `Is Trigger = true`
- `Coin_001` 是否挂 `DouyinScript`
- `CoinBillboard` 是否已进场景并挂 `CoinBillboardView`
- `CoinBillboard` 是否已挂 `CoinBillboardView`
- `CoinBillboard` 是否具有可见文本占位

### Manual Validation

- 若出现 `GetSys` / `GetMol` 为 `nil`，是否先完成框架入口、`CustomScriptsPath`、IOC 初始化链排查
- `CustomScriptsPath` 是否通过 MCP 回读和场景 override 双重确认已落盘
- 玩家进入触发区后是否只加一次金币
- 金币是否立即隐藏
- 是否必须真实接触金币物体本身才会触发收集，不允许明显提前吸附
- UI 是否实时刷新
- UI 是否跟随当前 `Actor` 头顶移动
- UI 文本颜色在默认灰色地面上是否保持可读
- 特效和音效是否与收集动作同步

## Agent Collaboration Contract

| Agent | Main Responsibility | Input | Output |
|------|------|------|------|
| `game-designer` | 收敛规则和反馈目标 | GDD | 最终玩法口径 |
| `architect` | 维护本契约 | GDD + 项目基线 | Lua-Unity 对接契约 |
| `lua-programmer` | 编写系统、模型、视图、注册脚本 | 本契约 | Lua 模块 |
| `unity-configurer` | 建场景对象、挂脚本、配 Collider / UI | 本契约 | Unity 场景改动 |
| `ui-art` | 金币图标、头顶 UI、特效音效资源 | 本契约 | 资源与命名交付 |
| `checker` | 跑规则与一致性回归 | 代码 + 场景 | 检查结果 |

协作顺序：

1. 先固定本契约
2. 先做 Phase 1 最小闭环
3. Lua 和 Unity 并行推进，但命名只认本契约
4. 用 checker + MCP 回读做一致性验收
5. 再加 Phase 2 的视觉增强

## Immediate Next Build Target

为了尽快把玩法跑起来，下一阶段直接以这个最小切片为目标：

- 新增 `CoinCollectionManagers`
- 新增 `Coin_001`
- 给 `Coin_001` 配置 Trigger Collider
- 创建 `CoinCollectionSystemRegister.lua`
- 创建 `CoinCollectionSystem.lua`
- 创建 `CoinCollectionModel.lua`
- 创建 `CoinTriggerView.lua`
- 先用最简单文本或占位 UI 做金币数显示

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `根据 CoinCollection-GDD 初始化玩法契约` | `Codex` |
| `2026-04-01` | `补充 CustomScriptsPath 回读、EvtMsgSystem listener 签名、运行时多实例防重复、Billboard 可读性与真实触碰半径等实测约束` | `Codex` |
