# Round 14 Technical Artist Readability Note

## Contrast Pass

- 文本材质：亮色文本，优先保证灰地面可见
- 背景板：深色背板，压制地面与模型噪声
- 排序层：文本渲染层高于普通场景几何

## Root / Visual Split

- root（交互壳）保持 `localScale = (1,1,1)`
- 所有视觉提示对象放入 `WorldPrompt` 子层
- 后续若要做弹跳或脉冲，仅作用于 child visual，不影响 root 触发壳

## Reusable Pattern Output

- `pattern.worldspace-text-readability`
- `pattern.runtime-root-visual-separation`
