# Codex Unity Automation Roadmap

## Purpose

定义一条从“仓库内静态检查 + 人工 Unity 接线”逐步升级到 “Codex 直接驱动 Unity 配置”的落地路线。

这份文档面向 Codex-first 体系，不把 `.claude/` 视为最终产品边界。

## Current Status

当前能力分成两层：

1. 仓库内静态层
   - 已有脚手架生成器
   - 已有 Lua 规则检查
   - 已有真实框架资产存在性检查
   - 已开始加入场景 YAML 轻量检查
2. Unity 编辑器直连层
   - 目标能力来自 `ai-game-developer` / `unity-mcp`
   - 当前这次 Codex 会话里，Unity MCP 原生 HTTP 握手已验证成功
   - 当前阻断点不在 Unity 侧，而在 Codex 沙箱内通过 Node `fetch()` 访问 `127.0.0.1:24302` 会被 `EPERM` 拦截
   - 因此 `tools/unity-mcp-http-bridge.js` 在该环境下无法作为可用前提，暂时不能把“经由 bridge 的 Unity 直连自动化”当成可用前提

## Validation Notes

2026-03-31 在当前 Codex 桌面会话内完成了最小协议验证：

1. `lsof -nP -iTCP:24302 -sTCP:LISTEN`
   - 确认 `unity-mcp` 正在监听 `24302`
2. `curl http://127.0.0.1:24302`
   - 服务返回 `Bad Request: Mcp-Session-Id header is required`
   - 说明 HTTP 服务可达，且明确要求会话头
3. `curl` 发送 `initialize`
   - 返回 `200 OK`
   - 返回 `Mcp-Session-Id`
   - `serverInfo.name = unity-mcp-server`
   - `serverInfo.version = 0.56.0.0`
4. 使用同一个 `Mcp-Session-Id` 发送 `notifications/initialized`
   - 返回 `202 Accepted`
5. 使用同一个 `Mcp-Session-Id` 发送 `tools/list`
   - 返回 `200 OK`
   - 能列出 `scene-list-opened`、`scene-get-data`、`gameobject-*`、`assets-*` 等工具
6. 通过 `python3 ... | node tools/unity-mcp-http-bridge.js` 验证 bridge
   - bridge 启动后立即在 `fetch()` 处失败
   - 错误为 `TypeError: fetch failed`
   - 在同一沙箱里直接用 Node 访问 `127.0.0.1:24302` 也会报 `connect EPERM`
7. 补充验证其他运行时
   - Python `urllib.request` 访问同一地址报 `Operation not permitted`
   - Ruby `Net::HTTP` 访问同一地址报 `Errno::EPERM`
   - 只有直接从 shell 执行 `curl` 时，本地 HTTP 请求可以成功到达 Unity MCP

结论：

- Unity MCP 服务本身可用
- MCP 协议初始化和后续 `tools/list` 流程可用
- 当前失败点是 Codex 沙箱对解释器进程发起的本地 TCP 连接限制，而不是 Unity MCP 握手协议本身
- 后续如果要在当前环境继续推进，需要优先解决“沙箱外 bridge”或“宿主原生 MCP 直连”这类传输层问题，而不是继续排查 Unity 编辑器端

## What We Can Reliably Automate Now

在不依赖 Unity 编辑器在线、不依赖 MCP 成功握手的前提下，先把这几类问题自动化：

- 主场景是否存在
- 场景里是否存在 `DouyinWorldRoot`
- 场景里是否存在基础地面 `Plane`
- `CustomScriptsPath` 是否为空，或是否偏离 `Assets/GamePlay`
- `DouyinWorldRoot` 绑定的网络生成配置是否能解析到真实 asset
- 框架 prefab / NetSpawn asset 是否存在
- Lua 中 `OnNetSpawned` 的高风险网络 API 使用是否缺少 guard

这一级别的目标不是“自动改 Unity”，而是先把阻断项从人工肉眼检查变成 Codex 可稳定发现的问题列表。

## Why MCP Still Matters

仅靠 YAML 文本检查，仍有几类问题不能稳定自动化：

- 某个 prefab 是否已真正拖入场景，但被解包、重命名或嵌套到复杂结构中
- Inspector 中某些对象引用是否来自序列化后的内部对象，而不是简单文件 GUID
- 某个组件字段是否能被安全写回
- 修改场景后是否需要 Unity 触发重新序列化、保存、导入或校验

这部分应由 Unity 编辑器内能力承担，而不是继续堆 bash/grep。

## Recommended Architecture

建议把 Unity 自动化拆成三段，而不是一步到位：

### Stage 0: Repo Static Guard

入口：

- `tools/check-douyin-vworld-project.sh`

职责：

- 发现目录、脚本、框架资源、场景 YAML 中的确定性问题
- 输出明确可执行的修复建议
- 作为所有自动化前的 preflight

### Stage 1: MCP Inspect

入口：

- Codex 调用 `ai-game-developer` / `unity-mcp`

职责：

- 列场景对象
- 定位 `DouyinWorldRoot`
- 读取 `DouyinScriptLoader` / `DouyinWorldRoot` 组件字段
- 查询 `Custom Scripts Folder`
- 查询 `NetSpawnObjectAsset`
- 查询场景中是否已有 `游戏框架.prefab`

这一层先只读，不自动写。

### Stage 2: MCP Apply

职责：

- 把 `Custom Scripts Folder` 设为 `Assets/GamePlay`
- 把 `NetworkSpawnConfig.asset` 或 `NetSpawnObjects.asset` 绑定到 `DouyinWorldRoot`
- 在缺少基础对象时自动放入 `Plane`
- 在规则允许时自动实例化框架 prefab
- 保存场景并输出变更摘要

这一层才是真正的“自动配置”。

## Suggested Execution Contract

未来建议把 Unity 自动化收敛为一个明确工作流：

1. `repo-check`
   - 跑仓库静态检查
   - 收集阻断项
2. `unity-inspect`
   - 通过 MCP 读取场景和组件状态
   - 把静态检查无法确认的项补齐
3. `plan-fixes`
   - 生成结构化修复计划
   - 区分只读发现 / 可自动修复 / 需人工确认
4. `unity-apply`
   - 仅执行已批准且可安全回放的修改
5. `unity-verify`
   - 再读一次场景
   - 输出最终验收报告

## FramebaseProject As A Driving Example

`/Users/tiger/FramebaseProject` 已经证明这条路线是必要的：

- 它是有效 Unity 项目
- `Assets/GamePlay/index.lua` 存在
- 使用的是 `Assets/GamePlay/NetworkSpawnConfig.asset`
- `MainWorld.unity` 中 `DouyinWorldRoot` 存在
- 但 `CustomScriptsPath` 当前为空，这是明确阻断项
- 同时它的目录结构比“单模块标准模板”更扁平，说明检查器必须兼容真实项目，而不能只兼容理想脚手架

## TEST-Codex-01 As Regression Sample

`/Users/_work/unity_workspace/TEST-Codex-01` 现在可以作为当前 Codex 工作流下的真实回归样本：

- 它是当前已打开并可通过 `ai-game-developer` MCP 直接读取和修改的 Unity 项目
- `SampleScene` 中已经确认存在 `DouyinWorldRoot`、`游戏框架`、`Plane`
- `CustomScriptsPath` 已确认指向 `Assets/GamePlay`
- `NetSpawnObjectAsset` 已确认绑定到 `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`
- 项目最初缺少 `Assets/GamePlay/index.lua` 和自定义模块目录骨架，现已补齐为最小样本
- 该项目不包含系统仓库级别的 `CLAUDE.md`、`.claude/settings.json`、`docs/`、`production/` 结构，说明检查器必须区分“系统仓库”与“独立 Unity 项目”

当前建议：

- 把 `TEST-Codex-01` 作为 `tools/check-douyin-vworld-project.sh` 的首个真实回归样本
- 后续每次调整 checker，都至少对这个项目重跑一遍
- 优先用它校准误报，而不是继续只靠理想模板推断规则

## Immediate Next Steps

按优先级建议：

1. 先把 `tools/check-douyin-vworld-project.sh` 升级成稳定的静态 preflight
2. 把 `FramebaseProject` 作为回归样本固定下来
3. 把“握手失败”的表述更新为“bridge 在沙箱里无法连本地 Unity MCP 端口”
4. 评估是否改为允许 `curl`/原生 HTTP 代理，或在无沙箱限制的进程里运行 bridge
5. 一旦 bridge 或等价传输层恢复可用，先实现只读 `unity-inspect`
6. 最后再做有保护的 `unity-apply`

## Exit Criteria

可以认为“半自动 Unity 配置”正式升级完成，当且仅当：

- Codex 能稳定发现 `CustomScriptsPath` 为空这类阻断项
- Codex 能通过 MCP 读取并确认 `DouyinWorldRoot` / `NetSpawnObjectAsset` / `Custom Scripts Folder`
- Codex 能在受控前提下自动修复至少一项常见 Unity 接线问题
- 修复后能再次自动验证结果，而不是回退到纯人工复查
