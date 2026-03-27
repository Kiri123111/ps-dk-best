local izi = require("common/izi_sdk")
local enums = require("common/enums")

local data = require("spells")
local menu = require("menu")

local SPELLS = data.SPELLS
local BUFFS = data.BUFFS
local CONSTANTS = data.CONSTANTS

local state = {
    me = nil,
    target = nil,
    targets = {},
    enemies = {},
    nearby_enemies = {},
    game_time_ms = 0,
    gcd = 1.5,
    runic_power = 0,
    runes = 0,
    enemy_count = 0,
    target_health_pct = 100,
    festering_wounds = 0,
    lesser_ghoul_ready_stacks = 0,
    has_sudden_doom = false,
    has_forbidden_knowledge = false,
    has_dark_transformation = false,
    has_reaping = false,
    spending_rp = false,
    epidemic_prio = false,
    cds_active = false,
    st_planning = false,
    adds_remain = false,
    is_aoe = false,
    combat_mode = 1,
    army_cd = 9999,
    waiting_for_army = false,
    last_army_cast_ms = 0,
    last_action = "",
    last_action_log_ms = 0,
    last_rotation_status = "",
    last_reaping_probe = "",
    last_user_notice = "",
    self_check_done = false,
}

local MODE_LABELS = {
    [1] = "自动",
    [2] = "群体",
    [3] = "单体",
}

local function set_status(status)
    if menu.set_status then
        menu:set_status(status)
    end
end

local function user_log(message)
    if state.last_user_notice ~= message then
        core.log(message)
        state.last_user_notice = message
    end
end

local function debug_log(message)
    if menu:is_debug_enabled() then
        core.log(message)
    end
end

local function sync_rotation_status_log()
    local plugin_enabled = menu:is_enabled()
    local rotation_enabled = menu:is_rotation_enabled()
    local status = string.format(
        "[邪DK] 脚本=%s 循环=%s 爆发=%s 模式=%s",
        plugin_enabled and "开启" or "关闭",
        rotation_enabled and "开启" or "关闭",
        (menu.is_cooldowns_enabled and menu:is_cooldowns_enabled()) and "开启" or "关闭",
        MODE_LABELS[menu:get_combat_mode()] or tostring(menu:get_combat_mode())
    )

    if state.last_rotation_status ~= status then
        core.log(status)
        state.last_rotation_status = status
    end
end

local function record_action(action_name)
    if not menu:is_debug_enabled() then
        state.last_action = action_name
        return
    end

    local previous_action = state.last_action
    local should_log = previous_action ~= action_name
        or (state.game_time_ms - state.last_action_log_ms) >= 1500

    state.last_action = action_name

    if should_log then
        izi.printf("[Unholy DK MVP] %s", action_name)
        state.last_action_log_ms = state.game_time_ms
    end
end

local function unit_has_buff(unit, buff_id)
    return unit ~= nil and buff_id ~= nil and unit:has_buff(buff_id) or false
end

local function unit_buff_remains_sec(unit, buff_id)
    if not unit or not buff_id then
        return 0
    end

    return unit:buff_remains_sec(buff_id)
end

local function unit_get_buff_stacks(unit, buff_id)
    if not unit or not buff_id then
        return 0
    end

    return unit:get_buff_stacks(buff_id)
end

local function unit_has_debuff(unit, debuff_id)
    return unit ~= nil and debuff_id ~= nil and unit:has_debuff(debuff_id) or false
end

local function unit_debuff_remains_sec(unit, debuff_id)
    if not unit or not debuff_id then
        return 0
    end

    return unit:debuff_remains_sec(debuff_id)
end

local function unit_get_debuff_stacks(unit, debuff_id)
    if not unit or not debuff_id then
        return 0
    end

    return unit:get_debuff_stacks(debuff_id)
end

local function unit_time_to_die(unit)
    if not unit then
        return 0
    end

    return unit:time_to_die()
end

local function get_primary_target()
    local targets = izi.get_ts_targets()
    for i = 1, #targets do
        local target = targets[i]
        if target and target.is_valid and target:is_valid() then
            if not target:is_damage_immune(target.DMG.ANY) and not target:is_cc_weak() then
                return target, targets
            end
        end
    end

    return nil, targets
end

local function update_cache()
    local me = izi.me()
    if not (me and me.is_valid and me:is_valid()) then
        set_status("等待角色")
        return false
    end

    if me:is_mounted() then
        set_status("骑乘中")
        return false
    end

    local target, targets = get_primary_target()
    local enemies = me:get_enemies_in_range(CONSTANTS.GENERAL_ENEMY_SCAN_RANGE) or {}
    local nearby_enemies = me:get_enemies_in_melee_range(CONSTANTS.MELEE_ENEMY_SCAN_RANGE) or {}

    state.me = me
    state.target = target
    state.targets = targets or {}
    state.enemies = enemies
    state.nearby_enemies = nearby_enemies
    state.game_time_ms = izi.now_game_time_ms()
    state.gcd = me:gcd()
    state.runic_power = me:get_power(enums.power_type.RUNICPOWER)
    state.runes = me:get_power(enums.power_type.RUNES)
    state.enemy_count = #enemies
    state.target_health_pct = target and target:get_health_percentage() or 100
    state.festering_wounds = unit_get_debuff_stacks(target, BUFFS.FESTERING_WOUND)
    state.lesser_ghoul_ready_stacks = unit_get_buff_stacks(me, BUFFS.LESSER_GHOUL_READY)
    state.has_sudden_doom = unit_has_buff(me, BUFFS.SUDDEN_DOOM)
    state.has_forbidden_knowledge = unit_has_buff(me, BUFFS.FORBIDDEN_KNOWLEDGE)
    state.has_dark_transformation = unit_has_buff(me, BUFFS.DARK_TRANSFORMATION)
    state.has_reaping = unit_has_buff(me, BUFFS.REAPING)
    state.combat_mode = menu:get_combat_mode()
    state.army_cd = SPELLS.ARMY_OF_THE_DEAD:is_learned() and SPELLS.ARMY_OF_THE_DEAD:cooldown_remains() or 9999

    local reaping_probe = string.format(
        "[Unholy DK MVP][ReapingProbe] buff=%s active=%s target=%s enemies=%d",
        tostring(BUFFS.REAPING),
        tostring(state.has_reaping),
        tostring(target and target:get_name() or "nil"),
        #enemies
    )

    if state.last_reaping_probe ~= reaping_probe then
        debug_log(reaping_probe)
        state.last_reaping_probe = reaping_probe
    end

    if state.combat_mode == menu.MODE.AOE then
        state.is_aoe = true
    elseif state.combat_mode == menu.MODE.SINGLE then
        state.is_aoe = false
    else
        state.is_aoe = state.enemy_count >= CONSTANTS.DEFAULT_AOE_THRESHOLD
    end

    state.spending_rp = state.runes < 2
        or (state.has_forbidden_knowledge and (state.runes < 4 or state.enemy_count >= 6))
        or state.has_sudden_doom
        or state.enemy_count >= 7
    state.epidemic_prio = (state.enemy_count >= 4 and not state.has_forbidden_knowledge)
        or (state.enemy_count >= 6 and state.has_forbidden_knowledge)
    state.cds_active = state.has_forbidden_knowledge
        or (state.has_dark_transformation and unit_buff_remains_sec(me, BUFFS.DARK_TRANSFORMATION) > 5)
    state.st_planning = state.enemy_count == 1
    state.adds_remain = state.enemy_count >= 2
    state.waiting_for_army = menu.is_cooldowns_enabled
        and menu:is_cooldowns_enabled()
        and SPELLS.ARMY_OF_THE_DEAD:is_learned()
        and state.army_cd > 0
        and state.army_cd <= 10

    return target ~= nil
end

local function run_self_check()
    if state.self_check_done then
        return
    end

    local trinket_1_id = get_equipped_item_id and get_equipped_item_id(13) or nil
    local trinket_2_id = get_equipped_item_id and get_equipped_item_id(14) or nil
    debug_log(string.format(
        "[Unholy DK MVP] Self-check OK | spec=Unholy | outbreak=%s death_coil=%s soul_reaper=%s | trinkets=%s/%s",
        tostring(SPELLS.OUTBREAK:id()),
        tostring(SPELLS.DEATH_COIL:id()),
        tostring(SPELLS.SOUL_REAPER:id()),
        tostring(trinket_1_id or "none"),
        tostring(trinket_2_id or "none")
    ))
    state.self_check_done = true
end

local function should_refresh_virulent_plague(target)
    return unit_debuff_remains_sec(target, BUFFS.VIRULENT_PLAGUE) < 3.0
end

local function try_maintain_disease(target)
    if not menu.AUTO_DISEASE:get_state() then
        return false
    end

    if not target then
        return false
    end

    if should_refresh_virulent_plague(target) then
        if SPELLS.OUTBREAK:cast_safe(target, "Refresh Virulent Plague") then
            record_action("Refresh Virulent Plague")
            return true
        end
    end

    return false
end

local function try_festering_scythe_condition(target)
    if not SPELLS.FESTERING_SCYTHE:is_learned() then
        return false
    end

    local has_buff = unit_has_buff(state.me, BUFFS.FESTERING_SCYTHE)
    local buff_remains = unit_buff_remains_sec(state.me, BUFFS.FESTERING_SCYTHE)
    local debuff_remains = unit_debuff_remains_sec(target, BUFFS.FESTERING_SCYTHE_DEBUFF)

    local should_cast = (has_buff and (buff_remains <= 3 or debuff_remains < 3))
        or ((not has_buff) and debuff_remains < 3)

    if should_cast and SPELLS.FESTERING_STRIKE:cast_safe(target, "Festering Strike (Scythe Condition)") then
        record_action("Festering Strike (Scythe Condition)")
        return true
    end

    return false
end

local function should_use_soul_reaper(target)
    if not SPELLS.SOUL_REAPER:is_learned() then
        return false
    end

    if not target then
        return false
    end

    return target:get_health_percentage() <= 35 or state.has_reaping
end

local function find_execute_target()
    local best_target = nil
    local lowest_hp = 101

    for i = 1, #state.enemies do
        local enemy = state.enemies[i]
        if enemy and enemy.is_valid and enemy:is_valid() then
            if not enemy:is_damage_immune(enemy.DMG.ANY) and not enemy:is_cc_weak() then
                local hp = enemy:get_health_percentage()
                if hp <= 35 and hp < lowest_hp then
                    best_target = enemy
                    lowest_hp = hp
                end
            end
        end
    end

    return best_target
end

local function try_soul_reaper_reaping(target)
    if not state.has_reaping then
        return false
    end

    local casted_on_execute = SPELLS.SOUL_REAPER:cast_target_if_safe(
        state.enemies,
        "min",
        function(enemy)
            local hp = enemy:get_health_percentage()
            if hp <= 35 then
                return hp
            end
        end,
        nil,
        true,
        10,
        "Soul Reaper (Reaping Execute)"
    )

    if casted_on_execute then
        record_action("Soul Reaper (Reaping Execute)")
        return true
    end

    if target and SPELLS.SOUL_REAPER:cast_safe(target, "Soul Reaper (Reaping Current)") then
        record_action("Soul Reaper (Reaping Current)")
        return true
    end

    return false
end

local function try_cooldowns(target)
    if not menu:is_cooldowns_enabled() then
        return false
    end

    if not target then
        return false
    end

    local ttd = unit_time_to_die(target)
    local can_use_major_cds = state.st_planning or state.adds_remain
    local army_learned = SPELLS.ARMY_OF_THE_DEAD:is_learned()
    local army_cd = army_learned and SPELLS.ARMY_OF_THE_DEAD:cooldown_remains() or 9999

    if army_learned and army_cd <= 0 and can_use_major_cds and ttd >= CONSTANTS.MIN_ARMY_TTD then
        if SPELLS.ARMY_OF_THE_DEAD:cast_safe(nil, "Army of the Dead") then
            state.last_army_cast_ms = state.game_time_ms
            record_action("Army of the Dead")
            return true
        end
    end

    local should_wait_for_army = army_learned and army_cd <= 10

    if (not should_wait_for_army) and can_use_major_cds and ttd >= CONSTANTS.MIN_DARK_TRANSFORMATION_TTD then
        if SPELLS.DARK_TRANSFORMATION:cast_safe(nil, "Dark Transformation") then
            record_action("Dark Transformation")
            return true
        end
    end

    if try_soul_reaper_reaping(target) then
        return true
    end

    local soul_reaper_target = find_execute_target()

    if soul_reaper_target then
        if SPELLS.SOUL_REAPER:cast_safe(soul_reaper_target, "Soul Reaper") then
            record_action("Soul Reaper")
            return true
        end
    end

    if SPELLS.PUTREFY:is_learned() then
        local should_putrefy = can_use_major_cds and state.runic_power < 90
            and SPELLS.DARK_TRANSFORMATION:cooldown_remains() > 15
        if should_putrefy and SPELLS.PUTREFY:cast_safe(target, "Putrefy") then
            record_action("Putrefy")
            return true
        end
    end

    return false
end

local function get_equipped_item_id(slot_id)
    if not state.me then
        return nil
    end

    local slot_info = state.me:get_item_at_inventory_slot(slot_id)
    if not slot_info or not slot_info.object then
        return nil
    end

    local item_object = slot_info.object
    if not item_object.get_item_id then
        return nil
    end

    local item_id = item_object:get_item_id()
    if not item_id or item_id <= 0 then
        return nil
    end

    return item_id
end

local function get_equipped_trinket(slot_id)
    local item_id = get_equipped_item_id(slot_id)
    if not item_id then
        return nil, nil
    end

    return izi.item(item_id), item_id
end

local function try_use_trinket_slot(slot_id, action_name)
    local trinket, item_id = get_equipped_trinket(slot_id)
    if not trinket or not item_id then
        return false
    end

    if trinket:equipped() and trinket:is_usable() then
        if trinket:use_self_safe(action_name) then
            record_action(action_name .. " (" .. tostring(item_id) .. ")")
            return true
        end
    end

    return false
end

local function try_trinkets()
    if not menu.TRINKETS:get_state() then
        return false
    end

    local time_since_army_ms = state.game_time_ms - state.last_army_cast_ms
    if state.last_army_cast_ms <= 0 or time_since_army_ms > 5000 then
        return false
    end

    local trinket_1 = get_equipped_trinket(13)
    local trinket_2 = get_equipped_trinket(14)

    local trinket_1_up = trinket_1 and trinket_1:cooldown_up() or false
    local trinket_2_up = trinket_2 and trinket_2:cooldown_up() or false

    if state.cds_active then
        if try_use_trinket_slot(13, "Use Trinket 1") then
            return true
        end

        if try_use_trinket_slot(14, "Use Trinket 2") then
            return true
        end

        return false
    end

    if trinket_1_up and not trinket_2_up then
        if try_use_trinket_slot(13, "Use Trinket 1") then
            return true
        end
    end

    if trinket_2_up and not trinket_1_up then
        if try_use_trinket_slot(14, "Use Trinket 2") then
            return true
        end
    end

    if trinket_1_up then
        if try_use_trinket_slot(13, "Use Trinket 1") then
            return true
        end
    end

    if trinket_2_up then
        if try_use_trinket_slot(14, "Use Trinket 2") then
            return true
        end
    end

    return false
end

local function single_target_rotation(target)
    if try_festering_scythe_condition(target) then
        return true
    end

    if state.spending_rp and SPELLS.DEATH_COIL:cast_safe(target, "Death Coil (spending_rp)") then
        record_action("Death Coil (spending_rp)")
        return true
    end

    if state.lesser_ghoul_ready_stacks == 0 and SPELLS.FESTERING_STRIKE:cast_safe(target, "Festering Strike") then
        record_action("Festering Strike")
        return true
    end

    if state.lesser_ghoul_ready_stacks >= 1 and SPELLS.SCOURGE_STRIKE:cast_safe(target, "Scourge Strike") then
        record_action("Scourge Strike")
        return true
    end

    if SPELLS.PUTREFY:is_learned() and (not SPELLS.SOUL_REAPER:is_learned()) then
        if SPELLS.DARK_TRANSFORMATION:cooldown_remains() > 12 and SPELLS.PUTREFY:cast_safe(target, "Putrefy ST") then
            record_action("Putrefy ST")
            return true
        end
    end

    if SPELLS.DEATH_COIL:cast_safe(target, "Death Coil Fallback") then
        record_action("Death Coil Fallback")
        return true
    end

    return false
end

local function aoe_rotation(target)
    if try_festering_scythe_condition(target) then
        return true
    end

    if state.spending_rp and state.epidemic_prio then
        if SPELLS.EPIDEMIC:cast_safe(target, "Epidemic (spending_rp)") then
            record_action("Epidemic (spending_rp)")
            return true
        end
    end

    if state.spending_rp and not state.epidemic_prio then
        if SPELLS.DEATH_COIL:cast_safe(target, "Death Coil (spending_rp)") then
            record_action("Death Coil (spending_rp)")
            return true
        end
    end

    if state.lesser_ghoul_ready_stacks == 0 and SPELLS.FESTERING_STRIKE:cast_safe(target, "Festering Strike") then
        record_action("Festering Strike")
        return true
    end

    if state.lesser_ghoul_ready_stacks >= 1 and SPELLS.SCOURGE_STRIKE:cast_safe(target, "Scourge Strike") then
        record_action("Scourge Strike")
        return true
    end

    if SPELLS.PUTREFY:is_learned() and SPELLS.PUTREFY:cast_safe(target, "Putrefy AOE") then
        record_action("Putrefy AOE")
        return true
    end

    if state.epidemic_prio then
        if SPELLS.EPIDEMIC:cast_safe(target, "AOE Fallback Epidemic") then
            record_action("AOE Fallback Epidemic")
            return true
        end
    end

    if SPELLS.DEATH_COIL:cast_safe(target, "AOE Fallback Death Coil") then
        record_action("AOE Fallback Death Coil")
        return true
    end

    return false
end

core.register_on_update_callback(function()
    if menu.on_update then
        menu:on_update()
    end

    sync_rotation_status_log()

    if not menu:is_enabled() then
        set_status("脚本关闭")
        return
    end

    if not menu:is_rotation_enabled() then
        set_status("循环关闭")
        return
    end

    if not update_cache() then
        return
    end

    run_self_check()

    local target = state.target
    if not target then
        set_status("无目标")
        return
    end

    if try_maintain_disease(target) then
        return
    end

    if state.waiting_for_army then
        set_status("等待大军")
    elseif state.is_aoe then
        set_status("群体中")
    else
        set_status("单体中")
    end

    if try_cooldowns(target) then
        return
    end

    if try_trinkets() then
        return
    end

    if state.is_aoe then
        aoe_rotation(target)
        return
    end

    single_target_rotation(target)
end)
