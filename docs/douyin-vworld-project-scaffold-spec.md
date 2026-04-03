# Douyin VWorld Project Scaffold Spec

## Purpose

定义一个新的抖音虚拟世界项目在初始化时必须具备的目录、文件和约定。
这份规范服务于后续的脚手架生成、仓库检查和 AI 自动补全。

## Scope

适用于：

- 新建抖音虚拟世界项目
- 现有 Unity 工程补齐标准结构
- AI 生成项目初始化文件时的基准

## Required Structure

```text
/
├── CLAUDE.md
├── .claude/
│   ├── docs/
│   ├── rules/
│   └── settings.json
├── Assets/
│   ├── DouyinVCreateSDK/
│   └── GamePlay/
│       ├── index.lua
│       ├── DouyinGameplayLuaFramework/
│       └── <GameName>/
│           ├── Systems/
│           ├── Model/
│           ├── Views/
│           ├── Config/
│           ├── Prefabs/
│           ├── Materials/
│           └── Effects/
├── ProjectSettings/
│   └── ProjectVersion.txt
├── design/
│   ├── gdd/
│   ├── art/
│   └── audio/
├── docs/
│   └── douyin-vworld-reference/
├── production/
│   ├── session-state/
│   ├── session-logs/
│   ├── tasks/
│   └── sprints/
└── tools/
```

## Required Files

### Repository Level

- `CLAUDE.md`
- `.claude/settings.json`
- `ProjectSettings/ProjectVersion.txt`

### Gameplay Entry

- `Assets/GamePlay/index.lua`

### Documentation Baseline

- `docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md`
- `docs/douyin-vworld-reference/VERSION.md`
- `design/gdd/game-concept.md` or an equivalent concept source

## Read-Only Zones

这些目录默认视为只读，不应该被业务开发直接修改：

- `Assets/DouyinVCreateSDK/`
- `Assets/GamePlay/DouyinGameplayLuaFramework/`

## Writable Gameplay Zones

这些目录是项目逻辑的主要落点：

- `Assets/GamePlay/<GameName>/Systems/`
- `Assets/GamePlay/<GameName>/Model/`
- `Assets/GamePlay/<GameName>/Views/`
- `Assets/GamePlay/<GameName>/Config/`
- `Assets/GamePlay/<GameName>/Prefabs/`
- `Assets/GamePlay/<GameName>/Materials/`
- `Assets/GamePlay/<GameName>/Effects/`

## Naming Conventions

### Lua Files

- System: `XxxSystem.lua`
- Register: `XxxSystemRegister.lua`
- Model: `XxxModel.lua`
- View: `XxxView.lua`

### Unity Objects

- 系统节点：`SystemManagers`
- 系统注册节点：`[SystemName]SystemRegister`
- 网络对象预制体：与 `NetSpawn("PrefabName", ...)` 中名字严格一致

## Minimum Bootstrap

一个最小项目至少要满足：

1. `index.lua` 可被平台加载
2. 官方框架已放到约定目录
3. Unity 场景存在 `DouyinWorldRoot`
4. 场景存在地面，防止小火人掉落
5. 至少有一个可注册的系统入口

如果项目已经导入真实框架资源，还应继续满足：

6. 框架预制体 `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab` 可用
7. `NetSpawnObjects.asset` 存在于框架约定路径
8. 场景中把 `Assets/GamePlay` 配到 `DouyinScriptLoader` 的 `Custom Scripts Folder`
9. 需要动态创建的网络对象已经在 `DouyinWorldRoot` 的网络对象生成配置中注册

## Validation Rules

脚手架检查器至少应验证：

- `index.lua` 是否位于固定路径
- SDK 和框架目录是否存在
- `ProjectVersion.txt` 是否为 2021.3.14f1
- 自定义代码是否写入只读目录
- 关键设计和参考文档是否存在

当项目已经导入真实框架资源时，还应补充验证：

- `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab` 是否存在
- `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset` 是否存在

注意：

- 场景中的 `DouyinWorldRoot`、`Custom Scripts Folder`、`NetSpawnObjects.asset` 绑定关系，当前仍主要依赖人工检查

## Future Automation Targets

后续可以基于这份规范生成：

- 新项目初始化器
- 项目健康检查器
- 最小可运行样板工程
- 文档和 Lua 模板自动补齐工具
