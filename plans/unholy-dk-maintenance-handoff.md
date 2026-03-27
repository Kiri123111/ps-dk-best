# 邪 DK 脚本交接给其他工具维护的方案

## 1. 目标

这份方案不是继续优化循环，而是解决一个更实际的问题：

- 如何让别的 AI 工具、自动化工具、外包开发者，或者新接手的人，能稳定维护这个脚本
- 如何降低他们误改逻辑、误删功能、误判 Buff ID 的风险
- 如何把当前项目从 个人上下文 变成 可交接系统

当前交接对象主要围绕以下文件：

- [`unholy_dk_izi_mvp/header.lua`](../unholy_dk_izi_mvp/header.lua)
- [`unholy_dk_izi_mvp/spells.lua`](../unholy_dk_izi_mvp/spells.lua)
- [`unholy_dk_izi_mvp/menu.lua`](../unholy_dk_izi_mvp/menu.lua)
- [`unholy_dk_izi_mvp/main.lua`](../unholy_dk_izi_mvp/main.lua)
- [`unholy_dk_izi_mvp/README.md`](../unholy_dk_izi_mvp/README.md)
- [`simc.txt`](../simc.txt)
- [`技能ID验证.md`](../技能ID验证.md)

## 2. 交接的核心原则

### 2.1 不要把脚本交给别人维护，而是把 决策依据 交给别人维护

真正最重要的不是代码本身，而是这三层信息：

1. 当前循环以什么为基线
2. 哪些逻辑是经过游戏实测修正的
3. 哪些 ID、Buff、状态是你人工确认过的

如果只给代码，不给规则，新工具接手后非常容易：

- 又把网页优先级抄回去
- 覆盖你已经验证过的例外逻辑
- 误改饰品、爆发、Soul Reaper、补病、Reaping 等关键分支

### 2.2 要把项目拆成 4 份知识资产

建议你把当前脚本拆成四种可交接资产：

#### A. 代码资产

也就是当前插件目录本身：

- [`unholy_dk_izi_mvp`](../unholy_dk_izi_mvp)

#### B. 规则资产

也就是循环基线来源：

- [`simc.txt`](../simc.txt)

#### C. 验证资产

也就是你人工确认过的技能与 Buff 规则：

- [`技能ID验证.md`](../技能ID验证.md)

#### D. 交接说明资产

也就是后续维护者必须先读的文档：

- [`plans/unholy-dk-izi-mvp-plan.md`](./unholy-dk-izi-mvp-plan.md)
- [`plans/unholy-dk-ux-launch-plan.md`](./unholy-dk-ux-launch-plan.md)
- 当前这份 [`plans/unholy-dk-maintenance-handoff.md`](./unholy-dk-maintenance-handoff.md)

## 3. 推荐的交接包结构

建议最终交给别的工具或维护者的最小交接包是：

1. 源码目录 [`unholy_dk_izi_mvp`](../unholy_dk_izi_mvp)
2. 规则基线 [`simc.txt`](../simc.txt)
3. ID 验证文档 [`技能ID验证.md`](../技能ID验证.md)
4. 一份 维护说明文档
5. 一份 变更日志

其中最缺的是第 4 和第 5 项。

## 4. 你最应该马上补的文档

### 4.1 维护说明文档

建议新增一份例如：

- `unholy_dk_izi_mvp/HANDOFF.md`

内容必须包括：

#### 1. 当前脚本目标

例如：

- 邪恶死亡骑士
- PVE 输出
- 当前以 [`simc.txt`](../simc.txt) 为基线
- 已按实测做了若干偏离修正

#### 2. 文件职责说明

要明确写出：

- [`header.lua`](../unholy_dk_izi_mvp/header.lua)：只做职业/专精加载校验
- [`spells.lua`](../unholy_dk_izi_mvp/spells.lua)：只放技能、Buff、Debuff、常量与物品定义
- [`menu.lua`](../unholy_dk_izi_mvp/menu.lua)：只放菜单、控制面板、显示文案、状态展示
- [`main.lua`](../unholy_dk_izi_mvp/main.lua)：只放缓存、变量、主循环、优先级逻辑

#### 3. 当前规则优先级来源

必须明确写：

- 单体与 AOE 以 [`simc.txt`](../simc.txt) 为准
- 某些 UX 与控制面板逻辑以 [`plans/unholy-dk-ux-launch-plan.md`](./unholy-dk-ux-launch-plan.md) 为准
- 某些 ID 以 [`技能ID验证.md`](../技能ID验证.md) 为准

#### 4. 当前人工修正过的例外

这一节最重要，必须逐条列出来。例如：

- 删除 [`Death and Decay`](../unholy_dk_izi_mvp/spells.lua)
- 补病只对当前目标
- 饰品在 [`Army of the Dead`](../unholy_dk_izi_mvp/main.lua) 后窗口使用
- `Reaping` 当前采用哪个 ID
- `Festering Scythe` 条件是如何映射到 [`Festering Strike`](../unholy_dk_izi_mvp/spells.lua)

如果不写这一节，后续任何工具都可能“好心修复”，结果把你实测后的正确行为改坏。

### 4.2 变更日志

建议新增：

- `unholy_dk_izi_mvp/CHANGELOG.md`

每次改动只记录三件事：

1. 改了什么
2. 为什么改
3. 依据是什么

例如：

- 移除枯萎凋零
- 原因：当前版本不需要，且用户实测要求禁用
- 依据：实测反馈，不再以网页优先级为准

这种写法对后续 AI 工具尤其重要，因为 AI 最怕的是看见结果，不知道原因。

## 5. 交给其他工具时的标准提示词模板

你以后把项目交给别的工具时，不要只说：

- 帮我优化这个脚本

而应该给它一个固定模板。

建议模板如下：

### 维护提示词模板

1. 先阅读以下文件：
   - [`unholy_dk_izi_mvp/HANDOFF.md`](../unholy_dk_izi_mvp/HANDOFF.md)
   - [`simc.txt`](../simc.txt)
   - [`技能ID验证.md`](../技能ID验证.md)
   - [`unholy_dk_izi_mvp/main.lua`](../unholy_dk_izi_mvp/main.lua)
   - [`unholy_dk_izi_mvp/menu.lua`](../unholy_dk_izi_mvp/menu.lua)
2. 当前脚本以 [`simc.txt`](../simc.txt) 为逻辑基线，不要自动改回网页攻略优先级
3. 先保持已验证行为不变，再做增量修改
4. 如果发现冲突，优先保留实测确认逻辑，并把冲突点列出来
5. 每次修改都必须说明：
   - 改动点
   - 依据
   - 风险

这会让别的工具从 猜测式维护 变成 受约束维护。

## 6. 最适合交接的维护任务类型

不是所有任务都应该直接交给别的工具。建议分层：

### 适合直接交接给工具的

- 菜单文案优化
- 控制面板状态展示
- README 与 FAQ 更新
- 日志分层与调试开关
- 新增不影响主循环的配置项
- 把现有逻辑整理成函数、拆文件、补注释

### 需要你先确认再交给工具的

- 技能优先级调整
- Buff / Debuff ID 变更
- 爆发顺序改动
- 饰品联动逻辑
- Soul Reaper / Reaping / Festering Scythe 这种已多次出问题的分支

### 不建议纯交给工具自行决定的

- 用网页攻略覆盖当前实测逻辑
- 擅自删掉调试探针
- 擅自重构整个 [`main.lua`](../unholy_dk_izi_mvp/main.lua)

## 7. 你应该建立的维护流程

建议你以后维护都走这个流程：

1. 先提需求
2. 指定依据来源
3. 说明哪些行为不能被改坏
4. 让工具先输出变更计划
5. 再允许实现
6. 最后记录到变更日志

这个流程比“想到什么直接改”稳定得多。

## 8. 对你当前项目最实用的下一步

如果你真的要把这个项目交给别的工具长期维护，我建议你下一步不是继续加功能，而是先补两份文件：

1. `unholy_dk_izi_mvp/HANDOFF.md`
2. `unholy_dk_izi_mvp/CHANGELOG.md`

这两份文件补完以后，任何新工具接手时都会稳定很多。

## 9. 一句话建议

**不要把当前脚本作为一堆 Lua 文件交出去，而要把它包装成 代码 + 规则基线 + 已验证例外 + 维护说明 的完整维护包。**

这样别的工具维护时，才不会一轮优化就把你已经实测调好的行为全部改坏。