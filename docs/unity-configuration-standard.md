# Unity Configuration Standard

## Purpose

定义抖音虚拟世界项目在 Unity 编辑器侧的标准配置方式。
这份文档比单个系统的配置指南更偏“全局标准”，用于约束所有项目的场景接线方式。

## Required Scene Baseline

每个主场景至少包含以下对象或配置：

| Item | Requirement | Notes |
|------|-------------|-------|
| `DouyinWorldRoot` | required | 场景中必须存在且唯一 |
| `游戏框架.prefab` | required | 作为框架基础对象拖入场景 |
| `NetSpawnObjects.asset` | required | 绑定到 `DouyinWorldRoot` |
| `Custom Scripts Folder` | required | 指向 `Assets/GamePlay` |
| `Plane` | required | 防止小火人掉落 |
| `SystemManagers` | recommended | 所有系统注册对象的容器 |

这些要求的上游依据主要来自：

- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/04-Lua-Scripting_Lua脚本与API/自定义 Module Script.md`

## Standard Hierarchy

```text
DouyinWorldRoot
游戏框架
Plane
SystemManagers
  ├── XxxSystemRegister
  ├── YyySystemRegister
  └── ZzzSystemRegister
Canvas
RuntimeObjects
```

## Script Binding Rules

| Object Type | Component | Script Path Pattern |
|-------------|-----------|---------------------|
| 系统注册对象 | `DouyinScript` | `YourGame.Systems.XxxSystemRegister` |
| 视图对象 | `DouyinScript` | `YourGame.Views.XxxView` |
| 网络对象 | `DouyinScript` + `Douyin Object Sync` | `YourGame.Prefabs.XxxObject` |

## NetSpawn Registration Rules

- 所有需要 `NetSpawn` 的预制体都必须注册到 `NetSpawnObjects.asset`
- 预制体名称必须与代码中的 `NetSpawn("PrefabName", ...)` 完全一致
- 网络预制体必须带 `Douyin Object Sync` 组件
- 如果使用框架封装的网络对象管理，还要确保对象在 `DouyinWorldRoot` 的网络对象生成配置中可被找到

上游依据：

- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/12_网络对象的注册，实现一个动态创建.md`
- `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinObjectService/09-DouyinObjectService.NetSpawn.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`

## Automated vs Manual Checks

适合自动检查的：

- 框架目录下是否存在 `Prefabs/`、`游戏框架.prefab`、`NetSpawnObjects.asset`
- 项目入口是否仍在 `Assets/GamePlay/index.lua`
- 自定义脚本根目录是否为 `Assets/GamePlay`

当前仍以人工场景检查为主的：

- `DouyinWorldRoot` 是否真的挂在场景里且唯一
- `游戏框架.prefab` 是否已拖入场景
- `Custom Scripts Folder` 是否真的在 Inspector 中指向 `Assets/GamePlay`
- `NetSpawnObjects.asset` 是否真的拖入 `DouyinWorldRoot`
- 某个网络预制体是否已注册到对应配置项

## Ground and Spawn Safety

- 主场景必须存在地面
- 默认地面位置：`(0, 0, 0)`
- 默认地面缩放：`(10, 1, 10)` 或按玩法空间扩展
- 不应把关键对象直接放在默认出生点冲突位置

## Resource Constraints

需要在 Unity 侧持续检查：

- 移动端性能预算
- 总粒子系统数量
- 材质和 Shader 数量
- 贴图分辨率上限
- 场景中网络对象数量

## Review Checklist

- `DouyinWorldRoot` 是否存在且唯一
- `NetSpawnObjects.asset` 是否已绑定
- `Custom Scripts Folder` 是否正确
- 所有 `SystemRegister` 是否已挂载正确脚本
- 所有需要联网的预制体是否已注册
- 是否存在基础地面
- 场景层级是否清晰可维护

若运行时出现 `GetSys` / `GetMol` 为 `nil`，先按
[docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)
核对官方入口、脚本路径和 IOC 初始化链，再决定是否进入业务代码排查。

## Relationship to Other Docs

- 单系统的详细步骤，参考 `.claude/docs/templates/unity-config-guide.md`
- 场景级验收清单，参考 `docs/unity-scene-config-checklist.md`
- 脚手架目录标准，参考 `docs/douyin-vworld-project-scaffold-spec.md`
- Lua 编码结构，参考 `.claude/docs/templates/lua-module-template.md`
