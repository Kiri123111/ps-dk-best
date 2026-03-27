local plugin = {}

plugin.name = "Unholy DK IZI MVP"
plugin.version = "0.1.0"
plugin.author = "Kilo Code"
plugin.load = true

local me = core.object_manager:get_local_player()
if not me or not me:is_valid() then
    plugin.load = false
    return plugin
end

---@type enums
local enums = require("common/enums")

if me:get_class() ~= enums.class_id.DEATHKNIGHT then
    plugin.load = false
    return plugin
end

local spec_id = enums.class_spec_id
local current_spec_id = me:get_specialization_id()
local unholy_spec_id = spec_id.get_spec_id_from_enum(spec_id.spec_enum.UNHOLY_DEATHKNIGHT)

if current_spec_id ~= unholy_spec_id then
    plugin.load = false
    return plugin
end

return plugin
