# 邪 DK 脚本变更日志

> 维护规则：每次变更至少记录 3 件事
>
> - 改了什么
> - 为什么改
> - 依据是什么

## 2026-03-27

### 交接与维护体系落地

- 新增 [`HANDOFF.md`](./HANDOFF.md)
- 新增 [`CHANGELOG.md`](./CHANGELOG.md)
- 目的：把当前项目整理成可交接维护包，而不是只交源码
- 依据：[`plans/unholy-dk-maintenance-handoff.md`](../plans/unholy-dk-maintenance-handoff.md)

## 2026-03-26

### 用户体验与上架优化

- 增强 [`menu.lua`](./menu.lua) 的控制面板状态展示
- 增加循环与爆发状态开关显示
- 增加状态摘要、日志分层、自检输出
- 目的：让脚本更适合上架给普通用户使用
- 依据：[`plans/unholy-dk-ux-launch-plan.md`](../plans/unholy-dk-ux-launch-plan.md)

### 控制面板与菜单中文化

- 将菜单与控制面板主要文案改成中文
- 压缩默认控制台日志，只保留关键开关状态
- 目的：降低新用户理解成本
- 依据：用户体验优化需求与实测反馈

### 补病逻辑修正

- 将 [`try_maintain_disease()`](./main.lua) 从爆发逻辑中解耦
- 使补病不再依赖爆发开关
- 目的：修复爆发关闭时不补病的问题
- 依据：实测反馈

### 饰品逻辑接入与修正

- 新增自动读取当前装备饰品槽位的逻辑
- 调整饰品使用接口为 IZI 物品接口的正确方法
- 将饰品使用绑定到 [`Army of the Dead`](./main.lua) 后窗口
- 目的：让饰品逻辑跟随当前装备并符合当前脚本设计
- 依据：[`simc.txt`](../simc.txt) 与实测反馈

### Soul Reaper 与 Reaping 分支迭代

- 调整 [`Soul Reaper`](./main.lua) 目标选择逻辑
- 增加 `Reaping` 识别探针与 Buff ID 修正
- 目的：解决实测中 Reaping 相关逻辑不触发的问题
- 依据：实测反馈与 Buff ID 修正

### 循环逻辑回归 SimC 基线

- 删除 [`Death and Decay`](./spells.lua) 相关实现
- 重新按 [`simc.txt`](../simc.txt) 梳理单体、AOE、变量层与爆发层
- 目的：避免网页攻略逻辑持续覆盖当前实测逻辑
- 依据：[`simc.txt`](../simc.txt)
