# Unity Scene Config Checklist

## Purpose

这是一份面向抖音虚拟世界项目的场景配置验收清单。

它的目标不是替代详细配置指南，而是提供一份可以直接在 Unity Inspector 和 Hierarchy 中逐项核对的标准检查表。

适用场景：

- 新项目第一次完成基础接线后
- 新系统接入场景后
- 出现 `NetSpawn`、脚本不执行、玩家掉落、网络对象不同步等问题时
- AI 生成 Unity 配置方案后的人肉验收

## Source Basis

这份清单主要基于以下官方资料整理：

- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/12_网络对象的注册，实现一个动态创建.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/04-Lua-Scripting_Lua脚本与API/自定义 Module Script.md`

## A. 场景根配置

- [ ] 场景中存在且仅存在一个 `DouyinWorldRoot`
- [ ] `DouyinWorldRoot` 挂在空物体上，不是重复实例
- [ ] 玩家出生点配置明确，没有把关键对象压在出生点位置
- [ ] 场景存在地面 `Plane` 或等效地表，能防止小火人下坠

## B. 框架接入

- [ ] 已导入真实 `DouyinGameplayLuaFramework`
- [ ] [游戏框架.prefab](/Users/_work/code/Claude-Code-Game-Studios/Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab) 对应的真实框架 prefab 已拖入场景
- [ ] 框架对象没有被误删关键子节点或关键组件
- [ ] 没有把业务代码直接写进 `DouyinGameplayLuaFramework/`

## C. 脚本加载路径

- [ ] `DouyinWorldRoot` 下能找到 `DouyinScriptLoader`
- [ ] `Custom Scripts Folder` 已指向项目的 `Assets/GamePlay`
- [ ] 项目入口文件是 `Assets/GamePlay/index.lua`
- [ ] `index.lua` 能加载官方框架，并只加载类定义，不误加载 `Register` 脚本

## D. 系统注册对象

- [ ] 场景中有统一的系统容器，如 `SystemManagers`
- [ ] 每个 `XxxSystemRegister` 都已挂载到明确的 GameObject
- [ ] 每个注册对象的 `DouyinScript` 绑定到了正确的 `XxxSystemRegister.lua`
- [ ] 没有把 `System` / `Model` 误挂到场景对象上代替 `Register`

## E. NetSpawn 配置

- [ ] 真实框架中的 `NetSpawnObjects.asset` 已存在
- [ ] `NetSpawnObjects.asset` 已绑定到 `DouyinWorldRoot`
- [ ] 每个需要动态生成的网络对象都已经注册到网络对象生成配置
- [ ] 网络对象配置中的“主键”与代码中的 `NetSpawn("PrefabName", ...)` 完全一致
- [ ] 对应的 prefab 资源确实存在，没有重命名后忘记同步代码

## F. 网络对象预制体

- [ ] 需要联网同步的 prefab 带有 `Douyin Object Sync` 或等效网络同步组件
- [ ] 网络对象 prefab 上挂载的 `DouyinScript` 脚本正确
- [ ] prefab 内需要同步的变量按 `---@varSync` 规范声明
- [ ] 没有把普通本地对象误当成网络对象去注册

## G. 运行时时序风险

- [ ] `OnNetSpawned()` 中如果使用 `GetLocalActor()`、`GetOwner()`、`HasOwnership()`、网络消息发送等高风险 API，已结合 `DouyinNetService.isNetworkSettled` 或 `OnNetworkSettled`
- [ ] 没有把 `OnNetSpawned()` 误当成“玩家生命周期已完成”或“房间数据已同步完成”
- [ ] `NetSpawn` 回调中如果要通知其他系统，已经做了延迟处理，而不是立即 `Emit`

## H. 常见故障排查

### 症状：Lua 脚本不执行

- [ ] `Custom Scripts Folder` 是否指向 `Assets/GamePlay`
- [ ] `Assets/GamePlay/index.lua` 是否存在
- [ ] `index.lua` 是否正确 `require "DouyinGameplayLuaFramework.Scripts.index"`

### 症状：`NetSpawn` 返回空、对象没生成、或报配置相关错误

- [ ] prefab 名称是否与 `NetSpawn("...")` 的 key 一致
- [ ] 网络对象是否已注册到 `NetSpawnObjects.asset` / `DouyinWorldRoot`
- [ ] prefab 是否带网络同步组件
- [ ] 场景中的框架基础对象是否已正确接入

### 症状：小火人一直掉落

- [ ] 是否存在地面
- [ ] 地面位置是否正确
- [ ] 出生点是否在可站立区域上方

## I. 验收结论

完成检查后，建议把结果记成三类之一：

- `PASS`：基础接线完整，可进入功能联调
- `CONCERNS`：可运行，但存在高风险配置遗漏
- `FAIL`：存在阻断项，需先修复再继续
