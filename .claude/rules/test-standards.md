---
paths:
  - "tests/**"
---

# Test Standards

测试规范。

## 核心原则

- 测试命名：`test_[系统]_[场景]_[预期结果]`
- 每个测试包含 Arrange/Act/Assert 结构
- Bug 修复必须附带回归测试

## 测试命名

```lua
-- ✅ 正确
function test_coin_system_add_coin_increases_balance()
    -- ...
end

-- ❌ 错误
function test1()
    -- ...
end
```

## 结构

```lua
function test_coin_system_add_coin_increases_balance()
    -- Arrange (准备)
    local coinSystem = CoinSystem.New()
    coinSystem:SetBalance(0)

    -- Act (执行)
    coinSystem:AddCoin(10)

    -- Assert (断言)
    assert(coinSystem:GetBalance() == 10, "Balance should be 10")
end
```

## 回归测试

每个 Bug 修复必须附带一个测试，该测试：
1. 重现原始 Bug
2. 验证修复后通过