# Douyin VWorld Player / Actor / Pet 重点知识

## Purpose

这份文档收束抖音虚拟世界里最容易混淆、但又会直接影响系统设计的一组基础概念：

- `Player`
- `Actor`
- `Pet`

目标不是做 API 全量摘录，而是明确哪些认知会直接影响：

- 场景该不该手动创建玩家对象
- Lua 逻辑该针对谁写
- UI 该绑定到谁
- 初始化时序该等哪个事件

## 核心结论

### 1. `Player`、`Actor`、`Pet` 不是一回事

- `Player` 是玩家身份与基础资料对象
- `Actor` 是世界里的显示/控制对象
- `Pet` 是合养精灵对象

官方明确指出：

- 玩家与合养精灵不是对等关系，而是“玩家操控合养精灵”
- 房间内“玩家人数”不等于“精灵人数”

这意味着：

- 不能把 `Player` 当成场景里需要手动摆放的角色物体
- 也不能把 `Actor` 和 `Pet` 混成同一个概念

## 2. 一般不需要在场景里手动创建“玩家相关物体”

对抖音虚拟世界玩法开发来说，玩家和其当前控制的 `Actor` 是运行时对象，通常应通过服务和事件获取：

- `DouyinPlayerService.GetLocalPlayer()`
- `DouyinActorService.GetLocalActor()`
- `OnPlayerJoined(player)`
- `OnActorSpawned(actor)`
- `OnPlayerTriggerEnter(player)`

因此，常规玩法里不应把 `SamplePlayer` 一类 prefab 当成正式玩家来源。

如果确实临时使用样本 prefab，也只能视为 debug 代理，不能写进正式契约当成“玩家对象要求”。

## 3. 金币玩法里应区分“对玩家生效”还是“对 Actor 生效”

金币收集这类玩法至少要先区分两层：

- 数据归属：一般应归到 `Player`
- 世界交互与显示：通常由 `Actor` 触发与承载

例如：

- 金币数量归属某个玩家，可用 `playerOpenID` / `playerID` 作为键
- 触发器进入、头顶 UI、骨骼挂点，则更接近 `Actor`

## 4. 初始化不能假设 `OnPlayerJoined` 和 `OnActorSpawned` 有顺序保证

官方明确说明：

- 对象生命周期与玩家生命周期并行
- `OnPlayerJoined()` 不一定在 `OnActorSpawned()` 之前
- `OnNetSpawned()` 和 `OnActorSpawned()` 也没有顺序保证

所以系统里不能写成：

- “先等 `OnPlayerJoined` 再假设 `Actor` 一定有了”
- “在 `OnNetSpawned` 里直接拿 `GetLocalActor()` 就一定有效”

## 5. 获取本地 Actor 不是任何时候都可靠

官方明确说明：

- `DouyinActorService.GetLocalActor()` 需要在 `OnActorSpawned()` 之后
- 而且用户必须携带精灵进入世界时才有效
- 在观察者场景下，`GetLocalActor()` 可能返回 `nil`

这意味着：

- 头顶 UI 或角色相关逻辑，应该做判空
- 不要把某个 `DouyinActor` 长期强缓存为永远有效

## 6. 面向玩法初始化时，`OnActorOperationChanged` 比单纯 `OnPlayerJoined` 更稳

官方框架示例已经给出一种更稳的做法：

- 在 `OnActorOperationChanged(actor)` 中判断 `actor.isLocal`
- 再加载本地玩家数据或做本地初始化

对“本地玩家可以真正开始操作角色”这类逻辑，这通常比单纯依赖 `OnPlayerJoined` 更稳。

## 7. 金币触发逻辑优先考虑 `OnPlayerTriggerEnter` / `OnActorTriggerEnter`

官方已有专门回调：

- `OnPlayerTriggerEnter(DouyinPlayer player)`
- `OnActorSpawned(DouyinActor actor)`

因此像金币触发区这种玩法，不一定非要通过 Unity 原生 `OnTriggerEnter(Collider other)` 去推断是谁碰到了。

在抖音虚拟世界语境里，更优先的思路是：

- 如果业务归玩家，优先看 `OnPlayerTriggerEnter`
- 如果业务归角色显示/动作，优先看 `Actor` 相关回调和服务

## 对系统设计的直接约束

下面这些规则应视为重点知识：

1. 不把 `Player` 或 `Actor` 当成常规场景静态对象手动创建。
2. 业务模型里区分“玩家数据”和“角色显示”。
3. 任何依赖本地角色的逻辑都必须判空。
4. 不假设 `OnPlayerJoined`、`OnActorSpawned`、`OnNetSpawned` 的顺序。
5. 头顶 UI 应设计成“运行时绑定到 Actor”，而不是依赖场景里预摆玩家代理。

## Recommended Usage In This Repo

对当前仓库后续开发，建议统一采用下面口径：

- `Player`：身份、持久化数据、归属
- `Actor`：移动、碰撞、骨骼挂点、头顶 UI 跟随
- `Pet`：合养精灵资产与双人操控语义

对于 `Coin Collection`：

- 金币数量归 `Player`
- 金币触发和头顶 UI 跟随归 `Actor`
- 不把 `SamplePlayer` 写进正式场景契约

## Sources

- 官方：`/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/玩家与合养精灵/39-玩家与合养精灵.md`
- 官方：`/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinPlayer/00_DouyinPlayer_Overview.md`
- 官方：`/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinActor/00_DouyinActor_Overview.md`
- 官方：`/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/73_DouyinScript.OnPlayerTriggerEnter.md`
- 官方：`/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/75_DouyinScript.OnActorSpawned.md`
- 官方：`/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
- 官方框架示例：`/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/08_数据库的注册，实现一个数据库存储.md`
