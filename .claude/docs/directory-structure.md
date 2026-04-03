# Directory Structure

```text
/
├── CLAUDE.md                           # Repository guidance for AI-assisted development
├── .claude/                            # Roles, workflow specs, hooks, rules, docs, templates
├── Assets/
│   ├── DouyinVCreateSDK/               # 平台 SDK（只读）
│   ├── GamePlay/
│   │   ├── index.lua                   # Lua 入口（固定位置）
│   │   ├── DouyinGameplayLuaFramework/ # 官方框架（只读）
│   │   └── <GameName>/                 # 项目自定义逻辑
│   │       ├── Systems/                # 系统层
│   │       ├── Model/                  # 数据层
│   │       ├── Views/                  # 视图层
│   │       ├── Config/                 # 配置层
│   │       └── Prefabs/                # 预制体和对象脚本
├── ProjectSettings/                    # Unity 编辑器配置
├── docs/
│   ├── douyin-vworld-reference/        # 平台约束和版本说明
│   ├── codex-workflow-entrypoints.md   # Codex 自然语言工作流入口
│   └── douyin-vworld-codegen-playbook.md # 生成前约束与角色 checklist
├── tools/                              # 脚手架、检查器、流水线工具
├── tests/                              # 测试与联调资产
└── production/
    └── session-state/                  # 本地会话状态
```

## Notes

- 这是抖音虚拟世界项目结构，不再以通用 `src/` 目录为主
- `Assets/GamePlay/index.lua`、`Assets/DouyinVCreateSDK/`、`Assets/GamePlay/DouyinGameplayLuaFramework/` 是关键约定路径
- 系统仓库本身应同时沉淀文档模板、Lua 模板、Unity 配置规范和验证规则
