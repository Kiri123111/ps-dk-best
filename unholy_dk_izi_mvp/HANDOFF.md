# 邪 DK 脚本维护交接说明

## 1. 项目目标

当前项目是一个面向邪恶死亡骑士的 PVE 输出脚本，当前实现目录在 [`unholy_dk_izi_mvp`](./)。

当前维护目标不是做通用框架，而是持续维护这个具体脚本的：

- 单体逻辑
- AOE 逻辑
- 爆发逻辑
- 饰品逻辑
- 控制面板与用户体验

## 2. 当前逻辑基线

后续维护必须遵循以下优先级：

1. 逻辑基线以 [`simc.txt`](../simc.txt) 为主
2. 已实测确认的例外，优先于网页攻略
3. 技能与 Buff ID 优先参考 [`技能ID验证.md`](../技能ID验证.md)
4. 用户体验和上架使用方式参考 [`plans/unholy-dk-ux-launch-plan.md`](../plans/unholy-dk-ux-launch-plan.md)
5. 维护策略参考 [`plans/unholy-dk-maintenance-handoff.md`](../plans/unholy-dk-maintenance-handoff.md)

**不要未经确认把网页攻略直接覆盖为新的唯一逻辑基线。**

## 3. 文件职责

### [`header.lua`](./header.lua)

只负责：

- 职业校验
- 专精校验
- 决定插件是否加载

不要把循环逻辑放进去。

### [`spells.lua`](./spells.lua)

只负责：

- 技能 ID
- Buff / Debuff ID
- 常量定义

不要把循环优先级写进去。

### [`menu.lua`](./menu.lua)

只负责：

- 菜单项
- 控制面板
- 状态显示文案
- 交互体验

不要把技能优先级逻辑堆进去。

### [`main.lua`](./main.lua)

只负责：

- 状态缓存
- 变量计算
- 主循环
- 单体优先级
- AOE 优先级
- 爆发逻辑
- 饰品逻辑

这是当前主要维护文件。

### [`README.md`](./README.md)

只负责：

- 用户说明
- 菜单说明
- 状态说明
- 已知限制

## 4. 当前已确认的关键例外

以下内容属于已确认例外，后续工具不要擅自改回默认攻略逻辑：

1. 删除 [`Death and Decay`](./spells.lua) 相关实现
2. 补病只对当前目标
3. 饰品逻辑绑定在 [`Army of the Dead`](./main.lua) 后窗口使用
4. [`Reaping`](./spells.lua) 当前使用已确认 ID
5. `Festering Scythe` 条件当前映射为 [`Festering Strike`](./spells.lua)
6. 控制面板和菜单默认使用中文
7. 控制台默认只显示精简开关状态，详细日志只在调试模式开启时输出

## 5. 当前控制面板与开关规则

必须保留以下用户体验原则：

- 控制面板优先显示用户看得懂的状态
- 循环开关与爆发开关分离
- 状态文案尽量使用中文
- 默认日志简洁，开发日志与用户日志分层

如果要新增控制面板项，请先判断它是不是高频使用项。

## 6. 维护规则

后续任何维护都应遵循：

1. 先阅读 [`simc.txt`](../simc.txt)
2. 再阅读当前 [`main.lua`](./main.lua)
3. 如果要改 ID，先更新 [`技能ID验证.md`](../技能ID验证.md)
4. 如果要改用户交互，先同步更新 [`README.md`](./README.md)
5. 每次改动都应写入 [`CHANGELOG.md`](./CHANGELOG.md)

## 7. 不允许直接做的事情

以下事情不要直接做，除非先明确记录原因：

- 用网页攻略完全覆盖当前实测逻辑
- 删除当前探针或调试入口而不说明原因
- 大规模重写 [`main.lua`](./main.lua) 却不保留行为对照
- 修改 Buff / Debuff ID 却不写验证来源
- 修改控制面板文案却不更新 [`README.md`](./README.md)

## 8. 推荐的维护流程

每次维护建议按下面流程走：

1. 明确需求
2. 明确依据文件
3. 列出不能改坏的行为
4. 先计划，再修改
5. 修改后记录到 [`CHANGELOG.md`](./CHANGELOG.md)

## 9. 交给其他 AI 工具的标准说明

如果后续把项目交给别的 AI 工具，请直接附上这段要求：

- 先阅读 [`Handoff.md`](./HANDOFF.md)、[`CHANGELOG.md`](./CHANGELOG.md)、[`simc.txt`](../simc.txt)、[`技能ID验证.md`](../技能ID验证.md)
- 当前脚本以 [`simc.txt`](../simc.txt) 为主基线，不要直接用网页攻略覆盖
- 已实测确认的例外优先保留
- 每次修改必须说明改动点、依据、风险
- 如果发现逻辑冲突，先列出冲突，不要直接替换
