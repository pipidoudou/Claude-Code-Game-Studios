# Douyin VWorld P0 Blocker Rule Pack

## Purpose

这份规则包只保留最容易导致直接崩溃、方向性误修或严重运行异常的高频问题。

它不是完整手册，而是所有 Agent 在生成、review、debug 前都应先过的最小门禁。

## How To Use

默认使用顺序：

1. 先过本规则包
2. 再按角色加载 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
3. 如涉及具体玩法，再进入对应 feature 契约

## P0 Rules

### P0-1 官方入口

- `Assets/GamePlay/index.lua` 默认按官方最小入口：
  `require "DouyinGameplayLuaFramework.Scripts.index"`
- 不要在没有官方依据前自创 bootstrap
- Rule IDs:
  - `DVR-RULE-ENTRY-001`
  - `DVR-RULE-ENTRY-002`

### P0-2 Loader 配置

- `DouyinScriptLoader.CustomScriptsPath` 必须正确指向 `Assets/GamePlay`
- 不要只看 Inspector，优先做 MCP 回读和 override 确认
- Rule IDs:
  - `DVR-RULE-LOADER-001`
  - `DVR-RULE-LOADER-002`

### P0-3 IOC 根因分层

- 如果 `GetSys/GetMol` 本身为 `nil`，先判定为框架初始化链问题
- 不要先给业务代码发明 fallback
- Rule ID:
  - `DVR-RULE-IOC-001`

### P0-4 Register / 监听时机

- `Register` 在 `Awake()` 注册
- 事件监听放 `Start()`
- Rule ID:
  - `DVR-RULE-LIFECYCLE-001`
  - `DVR-RULE-REGISTER-001`

### P0-5 Player / Actor 时序

- 不要默认 `Start()` 就一定能拿到本地 Actor
- 不要只押在 `OnPlayerJoined()`
- Rule ID:
  - `DVR-RULE-LIFECYCLE-002`

### P0-6 Event API 用法

- `EvtMsgSystem` listener 必须按 `function(eventName, data)` 或 `function(eventName, ...)`
- `Off(...)` 必须显式传 `eventName + listener`
- Rule IDs:
  - `DVR-RULE-EVENT-001`
  - `DVR-RULE-EVENT-002`

### P0-7 网络运行时多实例

- 场景里只有一个 `DouyinScript` 绑定，不等于运行时只有一个有效实例
- 监听型 View 必须防重复注册
- Rule ID:
  - `DVR-RULE-RUNTIME-001`

### P0-8 View 关键组件缓存

- View 脚本优先使用 `self.gameObject`
- 在 `Awake()` 缓存 `TextMesh` / `Renderer` / `Collider`
- Rule ID:
  - `DVR-RULE-RUNTIME-002`

### P0-9 网络稳定时序

- `OnNetSpawned()` 不等于网络已稳定
- 涉及 `GetLocalActor()`、`GetOwner()`、`HasOwnership()`、网络消息发送时，要结合 `DouyinNetService.isNetworkSettled` 或 `OnNetworkSettled`
- Rule IDs:
  - `DVR-RULE-NET-001`
  - `DVR-RULE-NET-002`

### P0-10 同步变量与主权

- `@varSync` 变量在 `OnNetSpawned()` 后再安全使用
- `SetValue()` 只能由主权方调用
- 声明 `@varSync` 的脚本实例必须启用网络脚本并可回读到对应同步变量绑定
- 同步写入失败必须提供可分类原因，避免只输出笼统失败结果
- Rule IDs:
  - `DVR-RULE-SYNC-001`
  - `DVR-RULE-SYNC-002`
  - `DVR-RULE-SYNC-003`
  - `DVR-RULE-SYNC-004`

### P0-11 场景基础对象

- 每个场景必须且只能有一个 `DouyinWorldRoot`
- 动态网络对象必须预先注册到 `NetSpawnObjectAsset`
- Rule IDs:
  - `DVR-RULE-SCENE-001`
  - `DVR-RULE-SPAWN-001`

## Exit Condition

如果一个任务在进入实现前仍不能回答下面问题，就不应继续推进：

1. 入口是否符合官方最小写法
2. Loader 是否已正确配置
3. 当前错误更像 framework / loader 还是 business
4. 生命周期是否符合平台时序
5. Event API 是否按官方方式使用
6. 网络是否真的稳定、主权是否真的成立
7. 场景中的 `DouyinWorldRoot` / `NetSpawnObjectAsset` 是否符合官方要求

## Relationship To Other Docs

- 全量统一手册见 [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
- 角色规则包见 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
- 编号规则目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-01` | `初始化 P0 blocker rule pack，把高频阻断规则从全量手册中收出来` | `Codex` |
| `2026-04-04` | `补充同步变量前置配置一致性与失败原因可追溯要求（DVR-RULE-SYNC-003/004）` | `Codex` |
