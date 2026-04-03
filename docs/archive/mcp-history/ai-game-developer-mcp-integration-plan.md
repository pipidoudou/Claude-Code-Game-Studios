# AI Game Developer MCP 接入方案建议

## Purpose

把当前 `ai-game-developer` / `unity-mcp` 的验证结果收敛成一份可执行接入方案，避免后续继续在错误方向上排查。

这份文档关注的是“Codex 如何稳定接入 Unity MCP”，不是 Unity 场景配置本身。

## Executive Summary

当前结论已经足够明确：

- Unity 侧 `unity-mcp-server` 可用
- 原生 HTTP MCP 协议可用
- 当前失败点是 Codex 沙箱内解释器进程不能直接发起到 `127.0.0.1:24302` 的 TCP 连接
- 因此，问题不在 `ai-game-developer` 能力，也不在 MCP 握手协议，而在传输接入层

基于这个结论，推荐采用：

- 推荐方案：`沙箱外 bridge` 或 `宿主原生 MCP 直连`
- 不推荐方案：继续在当前沙箱内优化 `node/python/ruby` bridge

原因很直接：

- 当前沙箱限制拦的不是单一语言 API，而是解释器进程对本地 TCP 的访问能力
- 这意味着换 `fetch`、换 HTTP 库、换 Python/Ruby 实现，预期都不会从根本上解决问题
- 继续在仓库内修改 `tools/unity-mcp-http-bridge.js`，大概率只会制造“看起来更复杂、实际上仍不可用”的假进展

## Verified Facts

已验证事实如下：

1. Unity MCP 监听正常
   - `lsof -nP -iTCP:24302 -sTCP:LISTEN` 可见 `unity-mcp`
2. 原生 HTTP 可达
   - shell 直接执行 `curl http://127.0.0.1:24302`，服务会正常返回错误响应，提示缺少 `Mcp-Session-Id`
3. MCP 初始化成功
   - shell 直接执行 `curl` 发送 `initialize`，返回 `200 OK`
   - 返回有效 `Mcp-Session-Id`
   - `serverInfo.name = unity-mcp-server`
   - `serverInfo.version = 0.56.0.0`
4. MCP 后续请求成功
   - 使用同一个 `Mcp-Session-Id` 发送 `notifications/initialized`，返回 `202 Accepted`
   - 再发送 `tools/list`，返回 `200 OK`
   - 能拿到 `scene-*`、`gameobject-*`、`assets-*` 等工具
5. 沙箱内解释器访问失败
   - Node `fetch` 访问本地端口报 `EPERM`
   - Python `urllib.request` 访问本地端口报 `Operation not permitted`
   - Ruby `Net::HTTP` 访问本地端口报 `Errno::EPERM`

由此可以推断：

- shell 级别命令可访问本地 Unity MCP
- 解释器进程内发起的本地 HTTP/TCP 连接受限
- 所以“桥接代码怎么写”不是第一问题，“桥接代码运行在哪一层”才是第一问题

## Decision

建议把接入决策分成两层：

### Layer 1: Transport

先解决 Codex 到 Unity MCP 的传输层可达性。

### Layer 2: Workflow

在传输层打通后，再实现：

- `unity-inspect`
- `unity-apply`
- `unity-verify`

如果 Layer 1 没解决，Layer 2 的任何实现都会停留在纸面。

## Options

### Option A: 宿主原生 MCP 直连

思路：

- 让 Codex 宿主直接把 `http://127.0.0.1:24302` 作为 MCP endpoint 接入
- 不经过仓库内 Node/Python/Ruby bridge

优点：

- 架构最干净
- 不需要维护额外 bridge 代码
- 最接近 MCP 的原生用法
- 一旦宿主支持，后续工作流层实现最稳定

缺点：

- 依赖宿主能力或宿主配置支持
- 当前仓库内无法单独完成，需要运行环境配合

适用条件：

- 可以修改 Codex 桌面端 MCP 配置
- 或运行环境已经支持直接注册 HTTP MCP server

结论：

- 这是长期最优方案
- 如果宿主支持，应优先选择

### Option B: 沙箱外 Bridge

思路：

- bridge 仍然存在，但不在当前受限沙箱内运行
- bridge 进程运行在沙箱外或宿主侧
- Codex 会话只和这个 bridge 通过受支持的 stdio/MCP 方式交互

优点：

- 不要求 Codex 宿主立即支持 HTTP MCP 原生接入
- 保留现有 `tools/unity-mcp-http-bridge.js` 这类桥接设计思路
- 可作为过渡方案，先打通只读 `unity-inspect`

缺点：

- 部署复杂度高于原生直连
- 需要额外管理 bridge 生命周期
- 需要定义谁启动、谁监控、谁重连

适用条件：

- 可以在宿主或本机受信任环境启动长期 bridge 进程
- 可以把该 bridge 注册到 Codex 可见的 MCP 配置里

结论：

- 这是当前最现实的过渡方案
- 如果短期内拿不到宿主原生 HTTP MCP 支持，优先落这个方案

### Option C: 仓库内解释器 Bridge

思路：

- 继续使用仓库内 `node/python/ruby` 脚本作为桥接进程
- 尝试更换 HTTP 库或连接方式

优点：

- 代码表面上最容易改
- 看起来迭代快

缺点：

- 已被当前验证直接否定
- 问题不在某个 HTTP 库，而在沙箱限制本身
- 继续投入只会消耗时间

结论：

- 明确不推荐

## Recommended Plan

推荐采用两阶段方案：

### Phase 1: 打通只读接入

目标：

- 让 Codex 稳定执行 `unity-inspect`
- 先只读，不改场景

推荐路径：

- 首选 `Option A: 宿主原生 MCP 直连`
- 备选 `Option B: 沙箱外 Bridge`

第一阶段只做这些能力：

- `scene-list-opened`
- `scene-get-data`
- `gameobject-find`
- `gameobject-get-data`
- `assets-find`
- `assets-get-data`

验收标准：

- 能读取当前打开场景
- 能定位 `DouyinWorldRoot`
- 能读取 `Custom Scripts Folder`
- 能确认 `NetSpawnObjectAsset`
- 能确认 `游戏框架.prefab` 是否已落地并挂入场景

### Phase 2: 打通受控写入

目标：

- 在已验证只读稳定后，再开放最小写入集

建议只开放这几类写入：

- 设置 `Custom Scripts Folder`
- 绑定网络生成配置 asset
- 放置缺失的基础 `Plane`
- 在规则允许时实例化框架 prefab
- 保存场景

保护措施：

- 所有写入前先做 `repo-check`
- 所有写入都必须生成变更前后摘要
- 所有写入都必须在 `unity-verify` 再读验证后才算成功

## First Week Execution Plan

### Day 1

确认接入路线归属：

- 如果能改宿主 MCP 配置，走 `Option A`
- 如果不能改宿主但能在本机常驻进程，走 `Option B`

输出物：

- 一条明确结论，不再保持双路径摇摆

### Day 2

完成最小传输层接入：

- 宿主直连 HTTP MCP，或
- 启动沙箱外 bridge 并把它接入 Codex

输出物：

- 在 Codex 会话里可调用 `tools/list`

### Day 3

实现只读 `unity-inspect` 工作流草案。

最低输出字段：

- 当前打开场景列表
- 主场景路径
- `DouyinWorldRoot` 是否存在
- `Custom Scripts Folder` 当前值
- `NetSpawnObjectAsset` 当前引用
- `游戏框架.prefab` 是否在项目中存在
- `游戏框架.prefab` 是否已在场景中实例化

输出物：

- 一个结构化检查结果

### Day 4

接入 `FramebaseProject` 做回归样本。

输出物：

- 一份固定格式的 inspect 报告
- 至少一个真实阻断项案例

### Day 5

决定是否进入写入阶段。

进入条件：

- 连续多次 `unity-inspect` 结果稳定
- 读取路径与字段值无误
- 没有会话丢失、字段误读、对象定位漂移问题

如果条件不满足：

- 继续只读，不进入 `unity-apply`

## Execution Contract

建议把实际接入工作固定成下面这个 contract：

1. `repo-check`
   - 跑静态检查
   - 先发现仓库层阻断项
2. `unity-inspect`
   - 只读查询 Unity 当前状态
3. `diff-findings`
   - 把静态检查与 Unity 实际状态合并
4. `plan-fixes`
   - 区分自动修复、人工确认、只读提示
5. `unity-apply`
   - 仅执行已批准修改
6. `unity-verify`
   - 再次读取并验证变更结果

## Ownership

建议职责边界如下：

- 宿主/运行环境
  - 提供 MCP 传输层可达性
  - 管理 bridge 或原生 HTTP MCP 注册
- 仓库内工具
  - 实现 `repo-check`
  - 实现结构化 inspect 输出
  - 实现修复计划和验收报告模板
- Unity MCP
  - 提供对象、组件、场景、资源的读写能力

这样可以避免把“运行环境问题”错误转嫁为“仓库脚本问题”。

## Risks

主要风险只有三类：

1. 传输层已通，但会话不稳定
   - 对策：先只做只读 inspect，不做写入
2. Unity 字段读取成功，但字段定位不稳定
   - 对策：先固定 `FramebaseProject` 做回归
3. 过早进入自动写入
   - 对策：把 `unity-apply` 放到第二阶段，先过只读验收

## Success Criteria

可以认为接入方案落地成功，当且仅当：

- Codex 会话里能稳定访问 Unity MCP 工具
- `unity-inspect` 能稳定输出关键配置状态
- `FramebaseProject` 可以重复通过同一套 inspect 流程
- inspect 结果能直接驱动修复计划，而不是人工二次翻译
- 进入 `unity-apply` 前，团队已经有清晰的传输层归属和运维方式

## Recommendation

最终建议：

- 立即停止在当前仓库内继续迭代解释器 bridge
- 优先推动 `宿主原生 MCP 直连`
- 如果宿主短期不支持，就落 `沙箱外 bridge`
- 在传输层打通前，仓库内只继续推进静态 `repo-check`
- 传输层一旦打通，第一件事不是自动写入，而是完成只读 `unity-inspect`
