# Douyin VWorld Rule Catalog

## Purpose

这份文档把已经在仓库内确认过来源、并适合被 Agent / checker / orchestrator 直接引用的规则整理成统一目录。

和候选池的关系：

- 候选经验先进入 [docs/douyin-vworld-candidate-rules.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-candidate-rules.md)
- 找到官方依据并回写到仓库内 L2 文档后，才能进入本目录

目标：

- 给 `review-checker`、`checker`、`architect`、`orchestrator` 一套可枚举的 `rule_id`
- 让验证报告和修正任务能直接引用“违反了哪条规则”
- 降低“只看 symptom、不指向规范依据”的情况

## Field Definition

每条规则至少包含：

- `rule_id`
- `category`
- `severity`
- `summary`
- `applies_to`
- `detection`
- `primary_sources`
- `repo_references`

## Categories

- `entry`
- `loader`
- `ioc`
- `lifecycle`
- `event`
- `network_sync`
- `network_spawn`
- `scene_baseline`
- `runtime_instance`
- `sample_contract`
- `unity_mcp`

## Rules

### DVR-RULE-ENTRY-001

- Category: `entry`
- Severity: `blocker`
- Summary: `Assets/GamePlay/index.lua` 默认应保持官方最小入口，不应自创 bootstrap
- Applies To: `codegen / review / debug / checker`
- Detection:
  - `index.lua` 未加载 `require "DouyinGameplayLuaFramework.Scripts.index"`
  - 或混入 `_G.GetSys` / `_G.GetMol` / `IOCContainer` 自定义 bootstrap
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)

### DVR-RULE-ENTRY-002

- Category: `entry`
- Severity: `blocker`
- Summary: `index.lua` 只加载类定义，不直接 `require Register`
- Applies To: `codegen / review / checker`
- Detection:
  - `index.lua` 直接加载 `XxxRegister.lua`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/01_框架 FAQ.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-LOADER-001

- Category: `loader`
- Severity: `blocker`
- Summary: `DouyinScriptLoader.CustomScriptsPath` 必须正确指向 `Assets/GamePlay`
- Applies To: `unity-configurer / review / debug / checker`
- Detection:
  - 场景组件回读为空
  - 或 override 未落盘
  - 或指向非约定脚本根
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- Repo References:
  - [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-LOADER-002

- Category: `loader`
- Severity: `high`
- Summary: `CustomScriptsPath` 问题要以 MCP 回读和场景 override 为准，不只凭 Inspector 外观判断
- Applies To: `review / debug / unity-configurer`
- Detection:
  - 仅凭截图或 Inspector 直接下结论
  - 未进行组件字段回读
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/archive/baselines/test-codex-01-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/baselines/test-codex-01-lua-unity-contract.md)

### DVR-RULE-IOC-001

- Category: `ioc`
- Severity: `blocker`
- Summary: 当 `GetSys/GetMol` 本身为 `nil` 时，应先判定为框架初始化链问题
- Applies To: `review / debug / orchestrator`
- Detection:
  - 运行时出现 `attempt to call a nil value (global 'GetSys')`
  - 但后续动作先去修改业务逻辑或发明 fallback
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
- Repo References:
  - [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-LIFECYCLE-001

- Category: `lifecycle`
- Severity: `high`
- Summary: `Register` 脚本在 `Awake()` 中注册，在 `Start()` 中做事件监听或依赖其他系统的启动
- Applies To: `codegen / review / checker`
- Detection:
  - 在 `Awake()` / `__init()` 中直接做 `EvtMsgSystem` 监听
  - 或 `Register` 未在 `Awake()` 中执行注册
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-LIFECYCLE-002

- Category: `lifecycle`
- Severity: `high`
- Summary: 玩家 / Actor 相关初始化不能只押在 `Start()` 或 `OnPlayerJoined()`
- Applies To: `codegen / review / debug`
- Detection:
  - 业务逻辑默认 `Start()` 就能拿到本地 Actor
  - 或只处理 `OnPlayerJoined()`，未处理 `OnActorSpawned()`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/75_DouyinScript.OnActorSpawned.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-EVENT-001

- Category: `event`
- Severity: `high`
- Summary: `EvtMsgSystem` listener 必须按 `function(eventName, data)` 或 `function(eventName, ...)` 取参
- Applies To: `codegen / review / checker`
- Detection:
  - listener 只写成 `function(data)`
  - 运行时把事件名字符串当成数据
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-EVENT-002

- Category: `event`
- Severity: `high`
- Summary: `EvtMsgSystem:Off(...)` 必须显式传 `eventName + listener`
- Applies To: `codegen / review / checker`
- Detection:
  - 只传 `listener`
  - 或缺少 `OnDestroy()` 清理
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-EVENT-003

- Category: `event`
- Severity: `high`
- Summary: 依赖 `EvtMsgSystem` 的 View / System 不能默认注册一次后永远有效
- Applies To: `codegen / review / debug / checker`
- Detection:
  - 框架日志显示 `EvtMsgSystem` 被后置重新注册或覆盖
  - MCP 回读和脚本绑定正确，但事件驱动 UI / prompt 仍不刷新
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-EVENT-004

- Category: `event`
- Severity: `high`
- Summary: 若 `GetSys("EvtMsgSystem")` 指向的实例发生变化，监听型 System / View 应能重绑到当前实例
- Applies To: `codegen / review / debug`
- Detection:
  - 脚本缓存旧 `EvtMsgSystem`
  - 运行时事件发出但监听不生效
  - 或 listener 只在初始 `Start()` 绑定一次
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-NET-001

- Category: `network_sync`
- Severity: `blocker`
- Summary: `OnNetSpawned()` 不等于网络环境已完全就绪
- Applies To: `codegen / review / debug / checker`
- Detection:
  - 在 `OnNetSpawned()` 中直接调用 `GetLocalActor()`、`GetOwner()`、`HasOwnership()`、发送网络消息
  - 且没有结合 `DouyinNetService.isNetworkSettled` 或 `DouyinNetService.OnNetworkSettled`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/01_DouyinNetService.isNetworkSettled.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/unity-scene-config-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-scene-config-checklist.md)

### DVR-RULE-NET-002

- Category: `network_sync`
- Severity: `high`
- Summary: 在 Unity 生命周期里调用网络相关 API 前，必须先判断 `DouyinNetService.isNetworkSettled`
- Applies To: `codegen / review / debug`
- Detection:
  - 在 `Awake / OnEnable / Start / Update` 中使用 `HasOwnership / GetOwner / SendMessageXXX / GetLocalActor`
  - 但未见 `DouyinNetService.isNetworkSettled` 防护
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-SYNC-001

- Category: `network_sync`
- Severity: `high`
- Summary: `@varSync` 数据应在 `OnNetSpawned()` 之后再安全读写
- Applies To: `codegen / review / debug`
- Detection:
  - 在 `Awake / Start` 就依赖同步变量正确值
  - 或在 `OnNetSpawned()` 之前对同步变量做业务判断
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-SYNC-002

- Category: `network_sync`
- Severity: `blocker`
- Summary: 同步变量 `SetValue()` 只能由主权方调用
- Applies To: `codegen / review / debug`
- Detection:
  - 对同步变量写入前未判断 `self:HasOwnership()`
  - 或把非主权客户端也当成合法写入方
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md)

### DVR-RULE-SYNC-003

- Category: `network_sync`
- Severity: `blocker`
- Summary: 任何声明 `@varSync` 的脚本实例，必须满足“网络脚本启用 + 同步变量绑定存在”
- Applies To: `unity-configurer / lua-programmer / review / checker / debug`
- Detection:
  - 脚本含 `@varSync` 声明，但对象侧 `DouyinScript.IsNetworked=false`
  - 或对象侧缺少对应同步变量绑定（例如 `ParaLuaBindingData` 未包含目标变量）
  - 或运行态出现“主权为真但同步变量对象缺失”的配置漂移现象
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/02-Network-Sync_多人联网与同步/多人联网概述.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/unity-scene-config-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-scene-config-checklist.md)
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)

### DVR-RULE-SYNC-004

- Category: `network_sync`
- Severity: `high`
- Summary: 同步变量写入失败必须产出可分类的失败原因，并可在 validation/reconciliation 中追溯
- Applies To: `lua-programmer / review / checker / qa / orchestrator`
- Detection:
  - 同步写入失败只给出笼统失败结果，无法区分前置条件不满足类型
  - 运行日志/提示/验证工件无法映射到明确 `root_cause` 与 `violated_rules`
  - follow-up 任务无法基于失败类别做稳定派发
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/01_DouyinNetService.isNetworkSettled.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/05_DouyinScript.HasOwnership.md`
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
- Repo References:
  - [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
  - [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-SPAWN-001

- Category: `network_spawn`
- Severity: `blocker`
- Summary: 动态网络对象必须先注册到 `NetSpawnObjectAsset`，且 prefab 名与 `NetSpawn("PrefabName", ...)` 的 key 完全一致
- Applies To: `unity-configurer / review / debug / checker`
- Detection:
  - 需要动态生成的对象未出现在网络对象生成配置中
  - 或注册主键与代码里的 prefab 名不一致
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/12_网络对象的注册，实现一个动态创建.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinObjectService/09_DouyinObjectService.NetSpawn.md`
- Repo References:
  - [docs/unity-scene-config-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-scene-config-checklist.md)
  - [docs/lua-unity-contract-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/lua-unity-contract-template.md)

### DVR-RULE-MCP-REF-001

- Category: `unity_mcp`
- Severity: `high`
- Summary: `gameObjectRef` / `componentRef` 应优先直接复用 MCP 返回的 `Reference`
- Applies To: `unity-configurer / review / debug / checker`
- Detection:
  - 把纯对象名直接传给 `gameobject-find` 或 `gameobject-component-get`
  - 导致 `Expected start of object token`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-REF-002

- Category: `unity_mcp`
- Severity: `medium`
- Summary: `assets-get-data` 等资产级工具的 `assetRef` 必须使用结构化资产引用，不能传裸 `instanceID`
- Applies To: `unity-configurer / review / debug`
- Detection:
  - 把数字 `instanceID` 直接当作 `assetRef`
  - 导致 `Expected start of object token`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-PARAM-001

- Category: `unity_mcp`
- Severity: `high`
- Summary: `componentNames`、`searchInFolders` 等参数需要按工具要求传 JSON 字符串数组
- Applies To: `unity-configurer / review / checker`
- Detection:
  - 把单个字符串传给 `System.String[]` 目标参数
  - 导致参数校验失败
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-PARAM-002

- Category: `unity_mcp`
- Severity: `medium`
- Summary: 向量、路径数组等 Unity MCP 参数不要混用普通 JSON 对象和工具要求的字符串化 JSON
- Applies To: `unity-configurer / review`
- Detection:
  - 参数看似结构正确，但工具端持续类型转换失败
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-MODIFY-001

- Category: `unity_mcp`
- Severity: `medium`
- Summary: `component-modify / object-modify` 连续序列化失败时，不应继续盲试参数结构
- Applies To: `unity-configurer / review / orchestrator`
- Detection:
  - 同一组件修改多次报 `Expected start of array` 等序列化错误
  - 仍继续重复试不同字典结构
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-MODIFY-002

- Category: `unity_mcp`
- Severity: `medium`
- Summary: 复杂 Unity 组件属性应升级为 `script_execute + 回读验证`，而不是执着于单次工具改值
- Applies To: `unity-configurer / review / debug`
- Detection:
  - `Rigidbody / Collider / enum` 类属性修改持续不稳定
  - 但 Agent 未切换到 `script_execute`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-DIAG-001

- Category: `unity_mcp`
- Severity: `high`
- Summary: MCP 回读已确认对象、脚本和组件在场时，不应继续把问题默认判成 `unity_config`
- Applies To: `review / debug / orchestrator`
- Detection:
  - 已有 `mcp_readback pass`
  - 但后续行动仍只是重复场景绑脚本或重建对象
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-MCP-DIAG-002

- Category: `unity_mcp`
- Severity: `high`
- Summary: 当场景事实正确但运行时无反应时，应优先排查事件链、物理链和生命周期，而不是继续重复接线
- Applies To: `review / debug / orchestrator`
- Detection:
  - 玩家 symptom 为“碰撞没反应 / HUD 不刷新”
  - 场景回读却已通过
  - 仍未检查 `EvtMsgSystem`、Rigidbody、触发链或生命周期
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-SAMPLE-003

- Category: `sample_contract`
- Severity: `medium`
- Summary: 新玩法对象运行异常时，应优先和同项目已跑通样例做组件级对照
- Applies To: `unity-configurer / review / debug`
- Detection:
  - 新对象触发不生效
  - 但没有先和 `coin-collection` 等已跑通样例对照组件差异
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/`
- Repo References:
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-SCENE-001

- Category: `scene_baseline`
- Severity: `blocker`
- Summary: 每个场景必须且只能有一个 `DouyinWorldRoot`
- Applies To: `unity-configurer / checker / review`
- Detection:
  - 场景中没有 `DouyinWorldRoot`
  - 或存在多个 `DouyinWorldRoot`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- Repo References:
  - [docs/unity-scene-config-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-scene-config-checklist.md)
  - [docs/sample-scene-douyin-init-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/sample-scene-douyin-init-checklist.md)

### DVR-RULE-REGISTER-001

- Category: `lifecycle`
- Severity: `high`
- Summary: `Register` 脚本必须使用全局生命周期函数，并显式定义 `Update()`
- Applies To: `codegen / review / checker`
- Detection:
  - `Register` 把生命周期写成类方法
  - 或缺少全局 `Update()`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/06_系统的注册，实现一个系统.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-RUNTIME-001

- Category: `runtime_instance`
- Severity: `high`
- Summary: 场景里只绑一个 `DouyinScript`，运行时也可能出现多个脚本上下文；监听注册必须防重复
- Applies To: `debug / review / codegen`
- Detection:
  - 场景回读只有一个绑定
  - 但日志中同一 View 出现多次 `Awake/Start`
  - 或同一事件被多个上下文重复处理
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-RUNTIME-002

- Category: `runtime_instance`
- Severity: `medium`
- Summary: View 脚本应优先使用 `self.gameObject` 并在 `Awake()` 缓存关键组件
- Applies To: `codegen / review`
- Detection:
  - 长期依赖裸全局 `gameObject`
  - 未缓存 `TextMesh` / `Renderer` / `Collider` 等关键组件
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
- Repo References:
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-RUNTIME-003

- Category: `runtime_instance`
- Severity: `high`
- Summary: 当对象已有 `Awake + OnSetRunContext + 状态更新` 但没有任何 `TriggerEnter / CollisionEnter` 时，应优先判定为 prefab 交互壳问题
- Applies To: `unity-configurer / review / debug / orchestrator`
- Detection:
  - 运行日志显示 View 已启动、网络上下文已建立、业务状态也已推进
  - 但交互回调完全不进入
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/67_DouyinScript.OnActorTriggerEnter.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/69_DouyinScript.OnActorCollisionEnter.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
  - [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

### DVR-RULE-RUNTIME-004

- Category: `runtime_instance`
- Severity: `high`
- Summary: 交互对象触发异常时，应先与同项目已跑通对象做“同壳 A/B”对照，再决定是否改 Lua 业务逻辑
- Applies To: `unity-configurer / review / debug`
- Detection:
  - 继续调系统逻辑、提示文案、HUD
  - 但没有先对齐 `DouyinNetworkGuid / DouyinScript / Rigidbody / 根 Collider / 子 SolidCollider / 组件顺序`
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)

### DVR-RULE-RUNTIME-005

- Category: `runtime_instance`
- Severity: `high`
- Summary: 自动触碰且需要实体阻挡的对象，应分离 root trigger 与 child solid collider
- Applies To: `unity-configurer / review / checker`
- Detection:
  - 用单一 collider 同时承担自动触发与实体阻挡
  - 或玩家体验表现为“能穿过去”与“触发不稳定”反复切换
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/67_DouyinScript.OnActorTriggerEnter.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/69_DouyinScript.OnActorCollisionEnter.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
  - [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md)

### DVR-RULE-RUNTIME-006

- Category: `runtime_instance`
- Severity: `high`
- Summary: root trigger 体积不能被实体 `SolidCollider` 完全包在里面
- Applies To: `unity-configurer / review / checker`
- Detection:
  - `trigger` world bounds 小于或等于 `solid` world bounds
  - 玩家被实体碰撞先挡住，导致永远进不到 trigger
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/67_DouyinScript.OnActorTriggerEnter.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/69_DouyinScript.OnActorCollisionEnter.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)

### DVR-RULE-RUNTIME-007

- Category: `runtime_instance`
- Severity: `high`
- Summary: 根对象如果承载 `Collider / DouyinScript`，不要用 root scale pulse 做反馈
- Applies To: `lua-programmer / unity-configurer / review`
- Detection:
  - `Update()` 里持续修改根对象 `transform.localScale`
  - 同时根对象还挂着交互碰撞体
  - 玩家表现为“物体自己膨胀碰到玩家时才触发”
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)

### DVR-RULE-RUNTIME-008

- Category: `runtime_instance`
- Severity: `medium`
- Summary: 交互对象与关键系统应保留最小调试日志，至少覆盖生命周期、触发入口、状态快照和系统调用结果
- Applies To: `lua-programmer / review / debug`
- Detection:
  - 出现交互无响应、状态不推进、HUD 不更新等问题
  - 但关键 View / System 没有最小诊断日志
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
- Repo References:
  - [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
  - [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)

### DVR-RULE-RUNTIME-009

- Category: `runtime_instance`
- Severity: `medium`
- Summary: Unity 结构调试若经历多次配置调整，应保留 before / after 快照与单变量实验记录，否则不应对真正根因下强结论
- Applies To: `unity-configurer / review / orchestrator`
- Detection:
  - 两次以上 prefab / scene / collider 调整
  - 但没有版本快照、实验目标和对应日志文件
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/`
- Repo References:
  - [docs/unity-debug-versioning-protocol.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-debug-versioning-protocol.md)
  - [docs/runtime-artifact-convention.md](/Users/_work/code/Claude-Code-Game-Studios/docs/runtime-artifact-convention.md)

### DVR-RULE-SAMPLE-001

- Category: `sample_contract`
- Severity: `medium`
- Summary: coin-collection 最小样例必须真实接触金币物体本身才触发收集
- Applies To: `unity-configurer / checker / manual validation`
- Detection:
  - 收集半径显著大于金币可视大小
  - 角色尚未触碰到金币就提前收集
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/56_DouyinScript.OnActorTriggerEnter.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/76_DouyinScript.OnPlayerTriggerEnter.md`
- Repo References:
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-SAMPLE-002

- Category: `sample_contract`
- Severity: `medium`
- Summary: coin-collection Billboard 文本必须在默认灰色地面上保持可读
- Applies To: `ui-art / unity-configurer / checker`
- Detection:
  - 文字颜色与场景背景对比过低
  - 头顶 UI 距离角色头部过远
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/Module Script/58-自定义 Module Script.md`
- Repo References:
  - [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)

### DVR-RULE-UI-001

- Category: `ui_system`
- Severity: `high`
- Summary: 屏幕 HUD / 面板类 UI 必须优先使用 `Canvas + UGUI`，不要用世界 `TextMesh` 伪装屏幕 HUD
- Applies To: `ui-art / unity-configurer / lua-programmer / review`
- Detection:
  - 把固定屏幕角落 HUD 直接做成世界 `TextMesh`
  - 依赖跟随相机或挂到相机前方的 3D 文字实现屏幕信息
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/新手入门/脚本教程 - 如何自定义世界中的 UI.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/35-UI 层级规范.md`
- Repo References:
  - [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

### DVR-RULE-UI-002

- Category: `ui_system`
- Severity: `high`
- Summary: 自定义世界 UI 必须做屏幕适配，至少包含 `Canvas Scaler`，参考分辨率采用官方建议的 `1170 x 2532`
- Applies To: `ui-art / unity-configurer / review / checker`
- Detection:
  - `Canvas` 存在但没有 `Canvas Scaler`
  - HUD / 面板在不同屏幕尺寸下发生明显裁切、越界或锚点漂移
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/35-UI 层级规范.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/36-UI 横竖屏适配.md`
- Repo References:
  - [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)
  - [docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md)

### DVR-RULE-UI-003

- Category: `ui_system`
- Severity: `medium`
- Summary: 自定义玩法 UI 需放在官方允许的 creator UI 层级区间，并避开原生主界面内容区
- Applies To: `ui-art / unity-configurer / review`
- Detection:
  - 自定义 HUD / 面板与官方主界面操作区重叠
  - `Canvas.sortingOrder` 未落在官方建议的 creator UI 区间
- Primary Sources:
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/35-UI 层级规范.md`
  - `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
- Repo References:
  - [docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md)
  - [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

## Recommended Adoption

建议下一步逐步接入：

1. `review-checker` 输出 `violated_rules`
2. `validation-report.json` 在 `checks` / `deviations` 中记录 `violated_rules`
3. `reconciliation.json` 在 follow-up 动作里记录 `source_rules`
4. checker/gate 按高优先级规则逐步做自动检查

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-01` | `初始化可枚举的 Douyin VWorld rule catalog，沉淀今天联调确认的高风险规则` | `Codex` |
| `2026-04-03` | `新增屏幕 HUD 必须采用 Canvas/UGUI、Canvas Scaler 适配与 creator UI 层级避让规则` | `Codex` |
| `2026-04-04` | `新增同步变量前置配置一致性与同步写失败原因可追溯规则（DVR-RULE-SYNC-003/004）` | `Codex` |
