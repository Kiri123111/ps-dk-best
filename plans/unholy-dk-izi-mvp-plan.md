# 邪 DK IZI SDK 最小可用版本映射方案

## 1. 目标范围

本方案只覆盖最小可用版本：

- 单体循环
- AOE 循环
- 爆发窗口
- 核心资源逻辑

本阶段**不纳入**：

- 饰品
- 药水
- 种族技能
- 防御技能
- 外部增益
- 复杂例外逻辑

## 2. 来源与框架判断

### 2.1 SimC 来源结构

当前 `simc.txt` 主要由以下动作段构成：

- `actions.precombat`
- `actions.variables`
- `actions.cooldowns`
- `actions.aoe`
- `actions.single_target`
- `actions.trinkets`
- `actions.racials`

由于这次范围限定为 MVP，所以真正进入首版实现的只有：

- `actions.variables`
- `actions.cooldowns`
- `actions.aoe`
- `actions.single_target`

### 2.2 框架选型

本实现优先采用 IZI SDK，而不是直接堆叠原始 Legacy 调用，原因如下：

1. `izi.spell()` 适合把 SimC 的动作行映射成可复用的技能对象
2. `spell:cast_safe()` 能把大量施法合法性校验收敛到统一入口
3. `izi.get_ts_targets()` 与单位扩展方法适合处理目标选择
4. 现有邪 DK 示例已经证明该路线适合该职业

## 3. 实现结构

建议插件采用四文件结构：

- `header.lua` 只负责职业与专精校验
- `spells.lua` 只负责技能、Buff、Debuff、常量定义
- `menu.lua` 只负责开关与基础配置
- `main.lua` 负责状态缓存、变量计算、单体与 AOE 分发

如果首版想继续压缩复杂度，也可以先做三文件结构：

- `header.lua`
- `spells.lua`
- `main.lua`

其中菜单先做最少集成，只保留：

- 全局启用
- 轮换启用热键
- AOE 阈值
- 爆发启用

## 4. SimC 到 IZI 的映射思路

### 4.1 技能对象层

在 `spells.lua` 中定义至少以下对象：

- `FESTERING_STRIKE`
- `FESTERING_SCYTHE`
- `SCOURGE_STRIKE` 或其可替代技能
- `DEATH_COIL`
- `EPIDEMIC`
- `OUTBREAK`
- `DEATH_AND_DECAY`
- `SOUL_REAPER`
- `DARK_TRANSFORMATION`
- `ARMY_OF_THE_DEAD`
- `PUTREFY`

同时定义需要读取的 Buff 与 Debuff：

- `VIRULENT_PLAGUE`
- `SUDDEN_DOOM`
- `FORBIDDEN_KNOWLEDGE`
- `DARK_TRANSFORMATION`
- `FESTERING_SCYTHE`
- `FESTERING_SCYTHE_DEBUFF`
- `REAPING`
- `LESSER_GHOUL_READY`

## 5. 变量层设计

把 SimC 中的变量先做成纯函数或缓存字段，每个 tick 更新一次。

### 5.1 必做变量

#### `spending_rp`

直接对应 SimC 的核心 Runic Power 消耗判断，首版建议拆成可读逻辑：

- 符文过低时开始倾向泄能
- 存在 `Sudden Doom` 时优先泄能
- 敌人数很高时优先使用 RP 消耗技能
- `Forbidden Knowledge` 激活时提高泄能倾向

#### `epidemic_prio`

根据敌人数与相关 Buff 决定是使用 `Epidemic` 还是 `Death Coil`。

#### `is_aoe`

MVP 不必完全照搬 `active_enemies>=4` 的所有仿真语义，先做为可配置阈值：

- 默认 `>= 4` 进入 AOE
- 菜单允许调整为 `>= 3` 或 `>= 5`

#### `cds_active`

由于本阶段只保留核心爆发窗口，先把它简化成：

- `Dark Transformation` 已开启
- 其他核心爆发 Buff 已开启

### 5.2 延后变量

以下变量保留接口，但首版可不完整实现：

- `st_planning`
- `adds_remain`
- 饰品同步变量
- 外部增益相关变量

## 6. 单体优先级映射

### 6.1 来自 SimC 的 MVP 单体骨架

按 `simc.txt` 当前顺序，单体最小映射可整理为：

1. `Festering Strike` 处理 `Festering Scythe` 天赋相关条件
2. `Death Coil` 当 `spending_rp` 为真
3. `Festering Strike` 当 `lesser_ghoul_ready.stack=0`
4. `Scourge Strike` 当 `lesser_ghoul_ready.stack>=1`
5. `Putrefy` 在指定冷却条件下
6. `Death Coil` 兜底

### 6.2 单体首版建议重组

为了更符合可维护代码，而不是逐行抄 SimC，建议重组为：

1. 爆发窗口技能
2. 病毒维护
3. RP 泄能逻辑
4. 伤口生成逻辑
5. 伤口消耗逻辑
6. 填充技能

建议在 `main.lua` 中做成：

- `try_cooldowns_st()`
- `try_maintain_disease()`
- `try_spend_runic_power_st()`
- `try_build_wounds_st()`
- `try_spend_wounds_st()`
- `single_target_rotation()`

## 7. AOE 优先级映射

### 7.1 来自 SimC 的 MVP AOE 骨架

按 `simc.txt` 当前顺序，AOE 最小映射可整理为：

1. `Death and Decay` 缺失时释放
2. `Festering Strike` 处理 `Festering Scythe` 条件
3. `Epidemic` 当 `spending_rp` 且 `epidemic_prio`
4. `Death Coil` 当 `spending_rp` 且非 `epidemic_prio`
5. `Festering Strike` 当 `lesser_ghoul_ready.stack=0`
6. `Scourge Strike` 当 `lesser_ghoul_ready.stack>=1`
7. `Putrefy`
8. `Epidemic` 或 `Death Coil` 兜底

### 7.2 AOE 首版建议重组

建议改造成两个阶段：

- 建立阶段
- 消耗阶段

具体顺序：

1. 放置 `Death and Decay`
2. 维持疾病
3. 爆发窗口技能
4. 按 `epidemic_prio` 决定 `Epidemic` 或 `Death Coil`
5. 伤口生成或消耗
6. 兜底资源消耗

## 8. 爆发窗口设计

首版爆发只纳入以下技能：

- `Army of the Dead`
- `Dark Transformation`
- `Soul Reaper`
- `Putrefy`

不纳入：

- 饰品同步
- 药水同步
- 种族爆发
- 外部增益

### 8.1 爆发逻辑建议

建立单独的 `try_cooldowns()`，按以下顺序：

1. `Outbreak` 先补关键疾病
2. `Army of the Dead` 仅在战斗可持续且场景合适时释放
3. `Dark Transformation` 在单体或 AOE 都可作为主爆发按钮
4. `Soul Reaper` 按目标血量阈值或收割窗口释放
5. `Putrefy` 在符合资源与冷却条件时释放

### 8.2 是否使用序列

本版建议**默认不用** IZI 序列系统，把爆发仍然写成普通优先级函数，原因：

- SimC 当前并非严格固定连招
- 先做普通优先级更易调试
- 真正需要绑定式开爆时再考虑 `advanced_sequence`

## 9. 疾病与目标选择

### 9.1 疾病维护

建议把 `Outbreak` 独立成公共函数：

- 单体目标缺少 `Virulent Plague` 时补
- AOE 场景优先覆盖当前主目标
- 第二阶段再考虑扩散与更精细 pandemic 刷新

### 9.2 目标来源

主目标来源优先采用：

- `izi.get_ts_targets()`

首版策略：

- 单体时取第一个目标
- AOE 时仍以第一个目标为主施法目标
- 复杂目标筛选先不做

## 10. 主循环结构

```mermaid
flowchart TD
    A[On Update] --> B[读取 me 与缓存资源]
    B --> C[检查插件与轮换开关]
    C --> D[获取 TS 目标与敌人数]
    D --> E[更新变量]
    E --> F{是否 AOE}
    F -->|是| G[执行爆发逻辑]
    G --> H[执行 AOE 逻辑]
    F -->|否| I[执行爆发逻辑]
    I --> J[执行单体逻辑]
```

## 11. 建议的函数拆分

在 `main.lua` 中建议拆成以下函数：

- `update_cache()`
- `compute_variables()`
- `should_use_epidemic()`
- `try_maintain_disease(target)`
- `try_cooldowns(target, state)`
- `try_spend_runic_power(target, state)`
- `try_build_wounds(target, state)`
- `try_spend_wounds(target, state)`
- `single_target_rotation(target, state)`
- `aoe_rotation(target, state)`
- `on_update()`

其中 `state` 应统一缓存：

- `runic_power`
- `runes`
- `enemy_count`
- `is_aoe`
- `spending_rp`
- `epidemic_prio`
- `cds_active`

## 12. MVP 菜单项

首版菜单建议只做：

- 启用插件
- 轮换热键
- 启用爆发
- AOE 阈值
- 是否自动补疾病

这样足够支撑最小可用版本，同时不会在第一版把菜单复杂度拉太高。

## 13. 交给 Code 模式的实施顺序

1. 建立插件目录与 `header.lua`
2. 编写 `spells.lua` 并补齐技能 ID 与 Buff 常量
3. 编写最小 `menu.lua`
4. 编写 `main.lua` 的缓存层与变量层
5. 实现公共函数：疾病、RP 泄能、伤口生成、伤口消耗
6. 实现 `single_target_rotation()`
7. 实现 `aoe_rotation()`
8. 实现 `try_cooldowns()`
9. 在主循环中接入目标选择与场景分发
10. 加入基础调试日志开关
11. 预留第二阶段扩展点：饰品、种族、药水、防御、精细 pandemic、特殊例外

## 14. 第二阶段扩展位

后续可直接在 MVP 上追加：

- 饰品逻辑
- 药水逻辑
- 种族技能
- 防御逻辑
- 更准确的 adds 规划
- 更精细的 epidemic 与 death coil 切换
- AOE 目标筛选与疾病扩散优化
- 预战逻辑

## 15. 当前结论

这个 SimC 对邪 DK 的映射，**完全适合先落到 IZI SDK 的最小可用方案**。最稳妥的做法不是逐行机械翻译，而是先把 SimC 拆成：

- 状态缓存层
- 变量判定层
- 爆发层
- 单体层
- AOE 层

这样后续加回饰品、药水、种族与更复杂例外时，不需要推翻主结构。
