# TEST-Codex-01 Lua-Unity 对接契约

## Basic Info

| Field | Value |
|------|------|
| Project | `TEST-Codex-01` |
| Scene | `Assets/Scenes/SampleScene.unity` |
| Feature / System | `SampleScene 最小抖音虚拟世界初始化样本` |
| Owner | `Codex + ai-game-developer MCP` |
| Status | `verified` |

## Gameplay Goal

这个样本当前不承载真实玩法，只承担“最小可运行抖音项目骨架”的职责。

它的目标是：

- 作为 checker 的第一份真实回归样本
- 作为 Unity MCP 自动配置的验证对象
- 作为后续真实玩法接入前的干净基线

当前明确不做：

- 不创建假的 `Bootstrap*.lua`
- 不预埋虚假的 System / Model / View 业务逻辑
- 不提前绑定具体 UI、动画和模型行为

## Scene Contract

### Required Scene Objects

| Object | Required | Responsibility | Notes |
|------|------|------|------|
| `DouyinWorldRoot` | yes | 世界根对象与官方运行时入口 | 已在场景中确认 |
| `游戏框架` | yes | 官方 Lua 框架基础对象 | 已在场景中确认 |
| `Plane` | yes | 基础地面 | 已在场景中确认 |

### Hierarchy Sketch

```text
DouyinWorldRoot
游戏框架
Plane
```

### Unity Component Binding

| Object | Component | Key Fields | Expected Value |
|------|------|------|------|
| `DouyinWorldRoot` | `DouyinScriptLoader` | `CustomScriptsPath` | `Assets/GamePlay` |
| `DouyinWorldRoot` | `DouyinWorldRoot` | `NetSpawnObjectAsset` | `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset` |

## Resource Contract

### Prefabs / Assets

| Resource | Type | Used By | Naming Contract | Notes |
|------|------|------|------|------|
| `Assets/DouyinVCreateSDK/World/Examples/DouyinWorldRoot/DouyinWorldRoot.prefab` | `Prefab` | `Scene` | `DouyinWorldRoot` | 官方根对象 |
| `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab` | `Prefab` | `Scene` | `游戏框架` | 官方框架基础对象 |
| `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset` | `Asset` | `DouyinWorldRoot` | `NetSpawnObjects.asset` | 网络对象注册表 |

### NetSpawn Contract

当前样本只要求 `NetSpawnObjectAsset` 已绑定，不要求任何具体业务网络对象已注册。

## Lua Contract

### Entry And Modules

| File | Required | Responsibility | Notes |
|------|------|------|------|
| `Assets/GamePlay/index.lua` | yes | 项目 Lua 入口 | 已创建 |
| `Assets/GamePlay/TestCodex01/Systems/` | yes | 未来系统目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Model/` | yes | 未来模型目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Views/` | yes | 未来视图目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Config/` | yes | 未来配置目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Prefabs/` | yes | 未来业务 prefab 目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Materials/` | yes | 未来材质目录 | 当前为空目录 |
| `Assets/GamePlay/TestCodex01/Effects/` | yes | 未来特效目录 | 当前为空目录 |

### Current index.lua

```lua
require "DouyinGameplayLuaFramework.Scripts.index"
```

当前约束：

- 按官方快速开始保持最小入口
- 不提前 require 任何假的业务模块
- 不在这里自定义 IOC bootstrap、`GetSys/GetMol` fallback 或额外框架内部兜底
- 真实业务逻辑落地前，保持这份入口最小化

## UI / Animation / Model Dependency Contract

当前样本没有真实 UI、动画和模型契约，只保留后续接入规则：

- UI 节点命名必须先进入契约，再写 Lua 访问逻辑
- 动画触发点必须先进入契约，再在 Lua 中绑定事件
- 业务模型 prefab 名必须先进入契约，再写 `NetSpawn` 或查找逻辑

## Naming And Reference Contract

| Kind | Canonical Name | Used In Lua | Used In Unity | Notes |
|------|------|------|------|------|
| Scene Object | `DouyinWorldRoot` | no | yes | 根对象名固定 |
| Scene Object | `游戏框架` | no | yes | 官方 prefab 实例名 |
| Scene Object | `Plane` | no | yes | 地面对象 |
| Script Root | `Assets/GamePlay` | yes | yes | Lua 与 Unity 共用脚本根路径 |
| Module Root | `TestCodex01` | yes | optional | 后续业务模块命名空间 |

## Validation Plan

### Auto-Checkable

- `Assets/GamePlay/index.lua` 存在
- `index.lua` 加载框架入口
- `index.lua` 不直接 require `Register`
- 场景存在 `DouyinWorldRoot`
- 场景存在 `游戏框架`
- 场景存在 `Plane`
- `CustomScriptsPath = Assets/GamePlay`
- `NetSpawnObjectAsset` 已绑定

### Current Result

`tools/check-douyin-vworld-project.sh --mode project /Users/_work/unity_workspace/TEST-Codex-01`

- `PASS: 34`
- `WARN: 4`
- `FAIL: 0`

当前 warning 为预期提示，不构成阻断：

- 这是 standalone Unity project
- 跳过 repository-doc baseline
- 跳过 production 目录检查
- SDK 目录存在 Lua 文件，提醒不要把业务逻辑写进去

## Agent Collaboration Contract

| Agent | Main Responsibility | Input | Output |
|------|------|------|------|
| `architect` | 维护样本契约 | 当前项目状态 | 契约文档 |
| `lua-programmer` | 后续新增真实模块 | 契约文档 | `TestCodex01/*` Lua 文件 |
| `unity-configurer` | 维护场景基线 | 契约文档 | 场景对象与组件配置 |
| `checker` | 跑静态规则与场景检查 | 项目目录与 MCP 回读 | 误报 / 漏报反馈 |

当前协作原则：

- 先拿这个样本校验流程，不急着写玩法
- 真实业务模块新增前，先补契约条目
- 任何新 prefab、新 UI、新脚本命名，先在契约里定名字
- 若运行时出现 `GetSys` / `GetMol` 为 `nil`，优先让 Agent 排查框架入口、脚本加载路径和 IOC 初始化链，而不是先给业务模块发明 fallback
- `DouyinScriptLoader.CustomScriptsPath` 要以 MCP 回读和场景 override 为准，不只看 Inspector 表面显示
- 若网络运行时出现“场景只有一个脚本绑定，但日志里像有多个实例在执行”，Agent 应先判定为运行时上下文差异，再决定是否要在项目 View 里加有效实例防重复保护

## Next Expansion

当开始做第一个真实玩法时，这份样本契约应继续补充：

- 第一个 `System / Model / View / Register`
- 第一个业务 prefab 与 `NetSpawn` 对应关系
- 第一个 UI 交互契约
- 第一个动画触发契约
