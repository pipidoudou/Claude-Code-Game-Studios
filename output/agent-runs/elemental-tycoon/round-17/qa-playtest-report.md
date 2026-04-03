# Round 17 QA Playtest Report

## Scope

- round: `round-17`
- module: `module.resource_collection.v1`
- focus: 运行态验证资源采集闭环

## Runtime Checklist (To Be Confirmed)

1. 进入运行后，可看到 `ET_ResourceProbe` 头顶状态文本（InRange/Collect/Currency/Element）。
- 状态：pending

2. 角色进入探针范围时，文本 `InRange` 变为 `true`。
- 状态：pending

3. 在范围内按 `E`，`Collect` 递增，`Currency/Element` 同步增长。
- 状态：pending

4. 连续按 `E` 时，冷却与重复采集行为稳定，无异常抖动。
- 状态：pending

5. 执行上述动作后，HUD、world prompt、战斗区域主路径无明显回归。
- 状态：pending

## Current QA Decision

- `round-17` 当前等待用户运行态验证回写。
