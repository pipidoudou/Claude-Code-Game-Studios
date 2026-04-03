# Round 16 QA Playtest Report

## Scope

- round: `round-16`
- module: `module.netspawn_sync.v1`
- focus: 运行态验证 NetSyncProbe 的网络/同步行为

## Runtime Checklist

1. 进入运行后，在场景中可看到 `ET_NetSyncProbe` 头顶状态文本（Spawned/Settled/Owner/Tick）。
- 状态：pass

2. 按 `N` 后，状态文本最后一行应回写 NetSpawn 成功/失败信息。
- 状态：pass

3. 按 `T` 时，若当前无 ownership，应显示 skip；若有 ownership，应看到 tick 增长。
- 状态：pass

4. 执行上述按键后，主路径（HUD、world prompt、战斗区域）无明显回归。
- 状态：pass

5. Owner 手动切换调试路径可用（`1/2/0` 覆盖，`O` 请求主权）。
- 状态：pass

## Current QA Decision

- 用户回写“正常了，符合预期”，`round-16` 运行态验证通过。
