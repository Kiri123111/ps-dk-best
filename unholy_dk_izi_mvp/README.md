# Unholy DK IZI MVP

这是一个基于 [`simc.txt`](../simc.txt) 的邪恶死亡骑士 IZI SDK 最小可用实现。

当前范围：

- 单体循环
- AOE 循环
- 基础爆发窗口
- 饰品自动使用（大军后窗口）
- Virulent Plague 维持
- 手动战斗模式切换
- 控制面板状态展示
- 启动自检与日志分层

当前不包含：

- 饰品
- 药水
- 种族技能
- 防御技能
- 外部增益
- 复杂例外处理

目录说明：

- `header.lua`：职业与专精校验
- `spells.lua`：技能与 Buff 常量
- `menu.lua`：菜单、调试与战斗模式
- `main.lua`：缓存、变量、单体和 AOE 逻辑

菜单项说明：

- `Enable Plugin`：总开关
- `Toggle Rotation`：轮换热键
- `Enable Cooldowns`：是否使用 MVP 中的爆发技能
- `Toggle Cooldowns`：爆发热键开关
- `Enable Trinkets`：是否启用自动饰品
- `Auto maintain Virulent Plague`：自动补疾病
- `Combat Mode`：自动、强制 AOE、强制单体
- `AOE threshold`：自动模式下切换到 AOE 的敌人数
- `Debug logs`：输出当前决策分支

控制面板说明：

- 显示 `Rotation Enabled/Disabled`
- 显示 `Cooldowns Enabled/Disabled`
- 在循环状态行中附带当前状态摘要，例如 `No Target`、`Mounted`、`Waiting Army`、`AOE Ready`、`ST Ready`

日志说明：

- 默认日志：只输出插件状态、自检结果与关键状态变化
- DEBUG 日志：额外输出技能决策与探针日志

自检说明：

- 首次进入有效角色后会执行一次启动自检
- 自检会输出当前关键技能 ID 与两个饰品槽的读取结果
- 这用于快速判断脚本是否成功加载到正确专精、技能对象是否正常创建、饰品槽是否可读

已知限制：

- 逻辑优先保持可维护性，没有逐行机械复制 SimC
- 某些 Buff/Debuff 依赖 [`common/enums`](common/enums) 中的枚举命名与版本同步
- `Putrefy`、`Dark Transformation` 与部分新版本技能仍建议在游戏内继续验证
- 某些特殊 Buff、饰品效果与条件联动仍需要继续根据实战日志校正

后续推荐扩展：

1. 补充饰品、药水与种族技能
2. 加入更细的疾病扩散与 pandemic 判定
3. 引入更准确的爆发窗口同步条件
4. 增加控制面板与更多菜单阈值
