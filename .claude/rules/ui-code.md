---
paths:
  - "Assets/GamePlay/**/Views/**"
---

# UI Code Rules (抖音虚拟世界)

View 层规范，适配移动端触控操作。

## 核心原则

- View 层**只负责显示**，**禁止**直接修改 Model 数据
- 所有用户交互通过 System 层处理
- View 通过事件监听 Model 变化更新显示

## 移动端适配

- 支持**触控操作**：点击、滑动、长按、拖拽
- 按钮点击需有视觉/音效反馈
- 适配竖屏和横屏布局
- 避免遮挡小火人主要活动区域

## 本地化

- UI 文案通过本地化系统，禁止硬编码
- 使用占位符支持变量替换

## 示例

```lua
-- ✅ 正确：View 通过 System 修改数据
function CoinView:Start()
    self._listeners = {}
    table.insert(self._listeners, EvtMsgSystem:On("OnCoinChanged", function(eventName, data)
        self:UpdateDisplay(data)
    end))
end

function CoinView:OnButtonClicked()
    local system = GetSys("CoinSystem")
    if system then
        system:AddCoin(10)
    end
end

-- ❌ 错误：View 直接修改 Model
function CoinView:OnButtonClicked()
    local model = GetMod("CoinModel")
    model:SetCoin(100)  -- 违反 MVC 规范
end
```

## 错误处理

```lua
-- ✅ 正确：获取 System 时检查 nil
function MyView:OnButtonClicked()
    local system = GetSys("CoinSystem")
    if not system then
        print("[ERROR] CoinSystem not found")
        return
    end
    system:AddCoin(10)
end
```

## 事件清理

```lua
function MyView:OnDestroy()
    if self._listeners then
        for _, listener in ipairs(self._listeners) do
            EvtMsgSystem:Off("OnCoinChanged", listener)
        end
    end
end
```

- View 依赖本地 `Player / Actor` 时，不要默认 `Start()` 就能拿到有效对象
- 需要结合 `OnPlayerJoined()`、`OnActorSpawned()` 或其他生命周期回调判空处理
- 如果运行时出现多个脚本上下文，只有拿到有效 `self.gameObject` / 关键组件的实例才应注册监听
