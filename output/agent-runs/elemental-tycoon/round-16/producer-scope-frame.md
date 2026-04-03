# Elemental Tycoon Round 16 Producer Scope Frame

## Round Identity

- feature: `elemental-tycoon`
- round: `round-16`
- simulation_module_id: `module.netspawn_sync.v1`
- module_type: `unity_network`
- workflow_mode: `master_planned`

## Round Goal

完成“动态对象与网络同步”最小可运行演练：在不扩展玩法主链的前提下，落地一个可观察的网络探针对象，验证 `isNetworkSettled` 防护、`HasOwnership` 写保护以及 `NetSpawn` 注册键可用性。

## In Scope

- 新增 `ET_NetSyncProbe` 运行探针对象
- 接入 `NetSyncProbeView.lua` 并启用网络对象模式
- 在运行态提供 `N`（NetSpawn）/`T`（sync write）触发检查点
- 输出待用户运行验证的 QA 清单

## Out Of Scope

- 新增战斗玩法
- 重构现有经济/战斗系统
- 修改 SDK / 框架源码
- 大规模多人玩法联调

## Must Follow Rules

- `DVR-RULE-SPAWN-001`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`

## Risk Register

- Risk: 在网络未稳定时调用 ownership / Net API
  - Control: 统一 `DouyinNetService.isNetworkSettled` 前置判断
- Risk: `@varSync` 写入未做 ownership guard
  - Control: 仅在 `self:HasOwnership()` 下执行 `SetValue`
- Risk: `NetSpawn` key 与注册配置不一致
  - Control: 使用现有 `NetSpawnObjects.asset` 已注册 key `NetworkBuff`

## Dispatch Owner Order

1. `producer`
2. `architect`
3. `lua-programmer`
4. `unity-configurer`
5. `review-checker`
6. `qa-tester`
7. `orchestrator`
