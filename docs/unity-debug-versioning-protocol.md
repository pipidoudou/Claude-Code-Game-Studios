# Unity 调试版本记录规范

## Purpose

这份规范用于解决 Unity / prefab / scene 调试里最常见的一个问题：

- 现象修好了
- 但没有留下可回放的配置记录
- 最后无法确认真正根因，只能得到模糊结论

目标：

- 让每次关键调试都有最小版本记录
- 让后续 Agent 能回答“哪次改动开始恢复”
- 让问题能被压缩到单变量，而不是一整组模糊变更

## Core Rule

只要任务涉及下列任一类变更，就必须留下版本记录：

- prefab 壳结构调整
- scene 实例组件调整
- `DouyinScript / DouyinNetworkGuid / Rigidbody / Collider` 变更
- 交互对象的 trigger / solid 尺寸调整
- 运行态触发问题的 A/B 诊断

## Minimum Record Set

每次关键实验至少记录 4 项：

1. `experiment_id`
2. `change_scope`
3. `before_snapshot`
4. `after_snapshot`

以及：

5. 对应日志文件
6. 预期结果
7. 实际结果
8. 结论

## Required Storage

记录必须进入仓库，而不是只留在聊天里。

推荐位置：

```text
output/agent-runs/<feature>/<round>/
  run-log.md
  snapshots/
    <experiment-id>-before.md
    <experiment-id>-after.md
```

## Snapshot Content

对交互类对象，快照至少应包含：

- prefab 路径
- scene 对象路径
- root 组件顺序
- `Transform.localScale`
- root collider 类型 / `isTrigger` / size / center / world bounds
- child `SolidCollider` 类型 / `isTrigger` / size / center / world bounds
- `DouyinScript` 绑定脚本名
- `DouyinNetworkGuid`
- 对应运行日志文件名

## Experiment Rule

### 1. 每次只改一组变量

例如：

- 只改 `trigger` 尺寸
- 只改根组件顺序
- 只改 scene instance override

不要在一次实验里同时改：

- collider 尺寸
- 组件顺序
- 脚本逻辑
- scene 重建

否则无法知道真正起作用的是哪一项。

### 2. 每次实验都要写“预期”

必须显式写：

- 这次想验证什么
- 如果成功，说明什么
- 如果失败，排除什么

### 3. 每次实验都要写“对应日志”

至少要绑定：

- 运行日志文件名
- 日志中关键行

否则无法把配置变更和运行结果对齐。

## Recommended Markdown Template

```md
## experiment: et.r06.refinery-shell-compare.01

- change_scope: 仅将 `ET_RefineryPad_A` 的 root 组件顺序收成与 `ET_PrimaryExtractorPad` 一致
- expected:
  - 若恢复触发，说明根组件壳是关键因素
  - 若仍失败，可排除“组件顺序”作为唯一根因
- log_file:
  - `/Users/tiger/Downloads/ProximaLog_2026-04-03_xx-xx-xx.log`

### before_snapshot
- prefab: ...
- root components: ...
- root collider: ...
- solid collider: ...

### after_snapshot
- prefab: ...
- root components: ...
- root collider: ...
- solid collider: ...

### result
- actual: ...
- conclusion: ...
```

## Review Rule

如果一个调试任务经历了 2 次以上 Unity 结构调整，却没有：

- before / after 快照
- 单变量实验说明
- 对应日志文件

则应判定为：

- 调试证据不足
- 不应对“真正根因”下强结论

## Relationship To Other Docs

- 交互壳调试知识见 [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
- 运行态工件位置见 [docs/runtime-artifact-convention.md](/Users/_work/code/Claude-Code-Game-Studios/docs/runtime-artifact-convention.md)
- 规则目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)
