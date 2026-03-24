# Douyin Virtual World — Version Reference

| Field | Value |
|-------|-------|
| **Platform** | Douyin Virtual World (抖音虚拟世界) |
| **Lua Version** | Lua 5.3 |
| **Unity Version** | 2021.3.14f1 (仅用于编辑器) |
| **SDK** | DouyinVCreateSDK |
| **Framework** | DouyinGameplayLuaFramework |

## Platform Overview

抖音虚拟世界是抖音平台提供的 UGC 游戏开发平台：

- **多人联网**: 支持多人实时在线互动
- **小火人/精灵**: 玩家以"小火人"形象活动，小火人由两个抖音用户合养
- **Lua 脚本**: 所有游戏逻辑使用 Lua 编写
- **Unity 编辑器**: 仅用于场景配置和预制体管理

## SDK 位置

```
Assets/DouyinVCreateSDK
```

## 框架位置

```
Assets/GamePlay/DouyinGameplayLuaFramework
```

## 重要约束

- **禁止修改** SDK 和框架代码
- Unity 版本固定为 2021.3.14f1
- 所有脚本必须使用 Lua

## 文档参考

- API 文档索引: `~/.claude/skills/douyin-vworld-dev/SKILL.md`
- 平台约束: `docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md`