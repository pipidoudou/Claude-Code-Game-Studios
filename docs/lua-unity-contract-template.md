# Lua-Unity 对接契约模板

## Purpose

这份文档用于把“玩法设计”翻译成一份同时约束 Lua 实现、Unity 场景配置、资源命名和联调验收的中间契约。

目标不是替代详细设计文档，而是保证下面几类工作始终对齐：

- Lua 模块编写
- Unity 场景与 Prefab 配置
- UI / 动画 / 模型资源接入
- MCP 自动检查与回读验证
- 多 Agent 并行协作

## How To Use

建议每个玩法子系统或每个可交付场景各维护一份契约文档。

推荐工作顺序：

1. 先写玩法目标和范围
2. 再列场景对象、资源对象、Lua 模块
3. 明确对象命名和引用关系
4. 标记哪些项可自动检查，哪些项必须场景内确认
5. 再让 Lua 编写和 Unity 配置并行推进

## Basic Info

| Field | Value |
|------|------|
| Project | `填写项目名` |
| Scene | `填写场景路径` |
| Feature / System | `填写玩法或系统名` |
| Owner | `填写责任人或 Agent` |
| Status | `draft / active / verified` |

## Gameplay Goal

- 这个场景或系统要实现什么核心玩法
- 玩家在这个场景里主要做什么
- 成功 / 失败 / 结束条件是什么
- 首轮只做什么，明确不做什么

## Scene Contract

### Required Scene Objects

| Object | Required | Responsibility | Notes |
|------|------|------|------|
| `DouyinWorldRoot` | yes | 世界根对象与运行时入口 | 必须唯一 |
| `游戏框架` | yes | 框架运行基础对象 | 由官方框架 prefab 提供 |
| `Plane` | yes | 基础地面 | 防止角色掉落 |
| `填写对象名` | yes/no | `填写职责` | `填写说明` |

### Hierarchy Sketch

```text
DouyinWorldRoot
游戏框架
Plane
RuntimeObjects
SystemManagers
Canvas
```

### Unity Component Binding

| Object | Component | Key Fields | Expected Value |
|------|------|------|------|
| `DouyinWorldRoot` | `DouyinWorldRoot` | `NetSpawnObjectAsset` | `填写 asset 路径` |
| `DouyinWorldRoot` | `DouyinScriptLoader` | `CustomScriptsPath` | `Assets/GamePlay` |
| `填写对象名` | `DouyinScript` | `Script Path` | `填写 Lua 模块路径` |
| `填写对象名` | `填写组件名` | `填写字段` | `填写值` |

## Resource Contract

### Prefabs / Assets

| Resource | Type | Used By | Naming Contract | Notes |
|------|------|------|------|------|
| `填写资源路径` | `Prefab / Material / Animation / Sprite / Audio` | `Lua / Scene / UI` | `填写命名规则` | `填写说明` |

### NetSpawn Contract

| Spawn Name | Prefab Path | Sync Needed | Registered In | Lua Caller |
|------|------|------|------|------|
| `填写 Spawn 名` | `填写 Prefab 路径` | yes/no | `NetSpawnObjects.asset` | `填写 Lua 模块` |

约束：

- `Spawn Name` 必须与 Lua 中调用名完全一致
- 网络对象必须在 Unity 侧已注册
- 需要同步的对象必须具备对应网络同步组件

## Lua Contract

### Entry And Modules

| File | Required | Responsibility | Notes |
|------|------|------|------|
| `Assets/GamePlay/index.lua` | yes | 项目入口 | 默认按官方最小入口加载框架 |
| `填写模块路径` | yes/no | `填写职责` | `System / Model / View / Register` |

### Module Responsibilities

| Module | Type | Depends On | Produces | Unity Dependency |
|------|------|------|------|------|
| `YourGame.Systems.XxxSystem` | `System` | `Model / Services` | `运行时逻辑` | `填写依赖对象或 prefab` |
| `YourGame.Views.XxxView` | `View` | `UI / World Object` | `表现与交互` | `填写依赖对象` |
| `YourGame.Systems.XxxSystemRegister` | `Register` | `IOC` | `模块注册` | `通常挂在场景对象` |

### Lifecycle Notes

- 哪些逻辑必须在 `Awake` 完成
- 哪些逻辑必须等 `OnNetSpawned`
- 哪些监听必须在 `OnDestroy` 里解绑
- 哪些 `GetSys / GetMol / GetMod` 调用必须显式判空
- 若 `GetSys / GetMol` 本身为 `nil`，应先排查框架入口、脚本路径和 IOC 初始化链，而不是先给业务代码补 fallback

## UI / Animation / Model Dependency Contract

### UI Contract

| UI Element | Source | Triggered By | Data Source | Notes |
|------|------|------|------|------|
| `填写 UI 名称` | `Canvas / Prefab` | `Lua event / button` | `Model / System` | `填写说明` |

### Animation Contract

| Animation | Bound Object | Triggered By | Lua Hook Needed | Notes |
|------|------|------|------|------|
| `填写动画名` | `填写对象` | `填写触发条件` | yes/no | `填写说明` |

### Art / Model Contract

| Asset | Placeholder Allowed | Final Owner | Lua Reference Needed | Unity Reference Needed |
|------|------|------|------|------|
| `填写资源名` | yes/no | `美术 / 技术美术 / 程序` | yes/no | yes/no |

## Naming And Reference Contract

| Kind | Canonical Name | Used In Lua | Used In Unity | Notes |
|------|------|------|------|------|
| Scene Object | `填写对象名` | yes/no | yes/no | `避免别名漂移` |
| Prefab | `填写 prefab 名` | yes/no | yes/no | `NetSpawn 名通常与 prefab 名对齐` |
| System | `填写系统名` | yes | no | `保持模块路径稳定` |
| Event | `填写事件名` | yes | optional | `避免口头命名不一致` |

## Validation Plan

### Auto-Checkable

- `index.lua` 是否存在且加载框架入口
- `index.lua` 是否避免误加载 `Register`
- `BaseSystem / BaseModelData` 初始化是否完整
- `GetSys / GetMol / GetMod` 是否存在明显未判空直接使用
- 监听是否有 teardown
- 场景是否存在 `DouyinWorldRoot`
- `CustomScriptsPath` 是否指向 `Assets/GamePlay`
- `NetSpawnObjectAsset` 是否已绑定

### MCP Read-Back

- 场景里是否存在必需对象
- 关键组件字段是否已写入
- 关键 Prefab 是否已实例化
- 指定对象是否挂了期望组件

### Manual Validation

- 视觉表现是否符合玩法预期
- 动画触发时机是否自然
- UI 层级和交互手感是否合理
- 调试器里的真实运行时行为是否符合预期

## Agent Collaboration Contract

| Agent | Main Responsibility | Input | Output |
|------|------|------|------|
| `game-designer` | 玩法目标与对象清单 | 产品意图 | 玩法说明与状态流 |
| `douyin-vworld-architect` | 生成本契约 | 玩法说明 | Lua-Unity 对接契约 |
| `douyin-vworld-programmer` | 编写 Lua 模块 | 对接契约 | Lua 文件与自测结果 |
| `unity-configurer` | 配置场景与 Prefab | 对接契约 | Unity 场景修改与 MCP 回读 |
| `ui-art` | UI / 动画 / 模型资源 | 对接契约 | 资源与命名交付 |
| `review-checker` | 自动检查和一致性验收 | 代码与场景 | checker 结果与修正意见 |

协作规则：

- 先改契约，再改代码和场景
- Lua 不直接猜 Unity 对象名
- Unity 不直接猜 Lua 模块名
- 命名变化先改契约，再做批量同步

## Change Log

| Date | Change | By |
|------|------|------|
| `填写日期` | `初始化契约` | `填写责任人` |
