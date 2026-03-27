local m = core.menu
local key_helper = require("common/utility/key_helper")
local control_panel_helper = require("common/utility/control_panel_helper")

local PLUGIN_PREFIX = "unholy_dk_izi_mvp"
local COMBAT_MODE = {
    AUTO = 1,
    AOE = 2,
    SINGLE = 3,
}
local COMBAT_MODE_OPTIONS = {
    "自动",
    "群体",
    "单体",
}

local function id(key)
    return string.format("%s_%s", PLUGIN_PREFIX, key)
end

local menu = {
    MODE = COMBAT_MODE,
    ROOT = m.tree_node(),
    ENABLED = m.checkbox(true, id("enabled")),
    ROTATION_KEY = m.keybind(999, false, id("rotation_key")),
    COOLDOWNS = m.checkbox(true, id("cooldowns")),
    COOLDOWNS_KEY = m.keybind(999, true, id("cooldowns_key")),
    TRINKETS = m.checkbox(true, id("trinkets")),
    AUTO_DISEASE = m.checkbox(true, id("auto_disease")),
    AOE_THRESHOLD = m.slider_int(2, 8, 4, id("aoe_threshold")),
    COMBAT_MODE = m.combobox(COMBAT_MODE.AUTO, id("combat_mode")),
    DEBUG = m.checkbox(false, id("debug")),
    STATUS_TEXT = "空闲",
}

function menu:is_enabled()
    return self.ENABLED:get_state()
end

function menu:is_rotation_enabled()
    return self.ENABLED:get_state() and self.ROTATION_KEY:get_toggle_state()
end

function menu:is_cooldowns_enabled()
    return self.COOLDOWNS:get_state() and self.COOLDOWNS_KEY:get_toggle_state()
end

function menu:get_combat_mode()
    return self.COMBAT_MODE:get()
end

function menu:is_debug_enabled()
    return self.DEBUG:get_state()
end

function menu:set_status(status)
    self.STATUS_TEXT = status or "空闲"
end

function menu:get_status()
    return self.STATUS_TEXT or "空闲"
end

function menu:on_update()
    control_panel_helper:on_update(self)
end

core.register_on_render_menu_callback(function()
    menu.ROOT:render("邪恶死亡骑士", function()
        menu.ENABLED:render("启用脚本")

        if not menu.ENABLED:get_state() then
            return
        end

        menu.ROTATION_KEY:render("循环开关键")
        menu.COOLDOWNS:render("启用爆发")
        menu.COOLDOWNS_KEY:render("爆发开关键")
        menu.TRINKETS:render("启用饰品")
        menu.AUTO_DISEASE:render("自动补病")
        menu.COMBAT_MODE:render("战斗模式", COMBAT_MODE_OPTIONS)
        menu.AOE_THRESHOLD:render("群体阈值", "自动模式下，敌人数达到该值时切换到群体逻辑")
        menu.DEBUG:render("调试日志", "仅在排查问题时开启，输出详细技能决策日志")
    end)
end)

core.register_on_render_control_panel_callback(function()
    local control_panel_elements = {}

    if not menu:is_enabled() then
        return control_panel_elements
    end

    control_panel_helper:insert_toggle(control_panel_elements, {
        name = string.format(
            "[邪DK] 循环 %s｜%s (%s)",
            menu:is_rotation_enabled() and "开启" or "关闭",
            menu:get_status(),
            key_helper:get_key_name(menu.ROTATION_KEY:get_key_code())
        ),
        keybind = menu.ROTATION_KEY,
    })

    control_panel_helper:insert_toggle(control_panel_elements, {
        name = string.format(
            "[邪DK] 爆发 %s (%s)",
            menu:is_cooldowns_enabled() and "开启" or "关闭",
            key_helper:get_key_name(menu.COOLDOWNS_KEY:get_key_code())
        ),
        keybind = menu.COOLDOWNS_KEY,
    })

    return control_panel_elements
end)

return menu
