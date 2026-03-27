Overview[​](https://docs.project-sylvanas.net/dev/api/game-object#overview "Direct link to Overview")
-----------------------------------------------------------------------------------------------------

The `game_object` class represents entities within the game world. This class provides a comprehensive set of methods to interact with and retrieve information about game objects, such as players, NPCs, items, and more. Almost everything that we are ever going to interact with is a game_object, so this class is one of the most important ones.

Functions[​](https://docs.project-sylvanas.net/dev/api/game-object#functions "Direct link to Functions")
--------------------------------------------------------------------------------------------------------

### Validation and Type Checks 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#validation-and-type-checks- "Direct link to Validation and Type Checks 📃")

### `is_valid() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_valid---boolean "Direct link to is_valid---boolean")

Checks if the `game_object` is valid (exists in the game world).

### `get_type() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_type---number "Direct link to get_type---number")

Returns the type identifier of the object.

### `get_class() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_class---number "Direct link to get_class---number")

Retrieves the class identifier of the object.

tip

You can use the following code to translate from class ID to class name:

`---@type enumslocal enums = require("common/enums")local function call_this_function_inside_the_on_update_callback()    local local_player = core.object_manager.get_local_player()    if not local_player then        return    end    local class_name = enums.class_id_to_name[local_player:get_class()]    core.log("This is my current class: " .. class_name)end`

### `is_basic_object() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_basic_object---boolean "Direct link to is_basic_object---boolean")

Determines if the object is a basic game object.

### `is_player() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_player---boolean "Direct link to is_player---boolean")

Checks if the object is a player.

### `is_unit() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_unit---boolean "Direct link to is_unit---boolean")

Checks if the object is a unit (NPC, creature, etc.).

### `is_item() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_item---boolean "Direct link to is_item---boolean")

Checks if the object is an item.

### `is_pet() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_pet---boolean "Direct link to is_pet---boolean")

Determines if the object is a pet.

### `is_minion() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_minion---boolean "Direct link to is_minion---boolean")

Determines if the object is a minion (alternative pets, such as summons that are not the main pet).

### `is_boss() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_boss---boolean "Direct link to is_boss---boolean")

Checks if the object is classified as a boss.

warning

Blizzard's "is_boss" function is not accurate, since only certain bosses like world bosses have this flag enabled. To check if a mob is a boss more accurately, you should use the function provided in the unit_helper module. Here is a code showing how to properly check if a unit is a boss or not:

`---@type unit_helperlocal unit_helper = require("common/utility/unit_helper")local function is_boss(target)    return unit_helper:is_boss(target)end`

### `is_item_bag() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_item_bag---boolean "Direct link to is_item_bag---boolean")

Checks if the object is a bag type item.

### Identification and Attributes 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#identification-and-attributes- "Direct link to Identification and Attributes 📃")

### `get_npc_id() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_npc_id---number "Direct link to get_npc_id---number")

Retrieves the NPC ID of the object (if applicable).

warning

This only works for npcs!

### `get_level() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_level---number "Direct link to get_level---number")

Returns the level of the object.

### `get_faction_id() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_faction_id---number "Direct link to get_faction_id---number")

Gets the faction ID the object belongs to.

### `get_target_marker_index() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_target_marker_index---number "Direct link to get_target_marker_index---number")

Retrieves the target marker (raid icon) index:

*   `0`: No Icon
*   `1`: Yellow 4-point Star
*   `2`: Orange Circle
*   `3`: Purple Diamond
*   `4`: Green Triangle
*   `5`: White Crescent Moon
*   `6`: Blue Square
*   `7`: Red "X" Cross
*   `8`: White Skull

#### `get_classification() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_classification---number "Direct link to get_classification---number")

Gets the classification of the object:

*   `-1`: Unknown
*   `0`: Normal
*   `1`: Elite
*   `2`: Rare Elite
*   `3`: World Boss
*   `4`: Rare
*   `5`: Trivial
*   `6`: Minus

#### `get_group_role() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_group_role---number "Direct link to get_group_role---number")

Retrieves the group role of the object:

*   `-1`: Unknown / None
*   `0`: Tank
*   `1`: Healer
*   `2`: Damage Dealer

#### `get_name() -> string`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_name---string "Direct link to get_name---string")

Returns the name of the object.

### `get_attack_speed() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_attack_speed---number "Direct link to get_attack_speed---number")

Retrieves the auto-attack swing speed.

### `get_unit_phase() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_unit_phase---number "Direct link to get_unit_phase---number")

Returns the phase ID of the game object.

### Status and State Checks 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#status-and-state-checks- "Direct link to Status and State Checks 📃")

### `get_specialization_id() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_specialization_id---integer "Direct link to get_specialization_id---integer")

Returns the spec_id if the game_object is a player.

### `get_creature_type() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_creature_type---integer "Direct link to get_creature_type---integer")

Returns the type of the creature.

### `is_dead() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_dead---boolean "Direct link to is_dead---boolean")

Checks if the object is dead.

### `is_ghost() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_ghost---boolean "Direct link to is_ghost---boolean")

Returns true when the game object is a ghost (not dead but not alive either).

### `is_feign_death() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_feign_death---boolean "Direct link to is_feign_death---boolean")

Checks if the object is feigning death. Useful for hunters — a feigning unit appears dead but is not actually dead.

### `is_visible() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_visible---boolean "Direct link to is_visible---boolean")

Checks if the object is visible or not. Also might be useful to check if an object is alive / useful or it's removed from the game (for example, a trap expiring).

### `is_mounted() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_mounted---boolean "Direct link to is_mounted---boolean")

Determines if the object is mounted.

### `is_outdoors() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_outdoors---boolean "Direct link to is_outdoors---boolean")

Checks if the object is outdoors.

### `is_indoors() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_indoors---boolean "Direct link to is_indoors---boolean")

Checks if the object is indoors.

### `is_in_combat() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_in_combat---boolean "Direct link to is_in_combat---boolean")

Checks if the object is currently in combat.

### `is_moving() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_moving---boolean "Direct link to is_moving---boolean")

Determines if the object is moving.

### `is_dashing() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_dashing---boolean "Direct link to is_dashing---boolean")

Checks if the object is dashing.

### `is_flying() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_flying---boolean "Direct link to is_flying---boolean")

Checks if the object is currently flying.

### `is_auto_attacking() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_auto_attacking---boolean "Direct link to is_auto_attacking---boolean")

Returns whether the game object currently has auto attack toggled on.

### `is_casting_spell() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_casting_spell---boolean "Direct link to is_casting_spell---boolean")

Checks if the object is casting a spell.

### `is_channelling_spell() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_channelling_spell---boolean "Direct link to is_channelling_spell---boolean")

Determines if the object is channeling a spell.

### `is_active_spell_interruptable() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_active_spell_interruptable---boolean "Direct link to is_active_spell_interruptable---boolean")

Checks if the currently casting spell can be interrupted.

### `is_glow() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_glow---boolean "Direct link to is_glow---boolean")

Checks if the object is glowing.

### `set_glow(state: boolean)`[​](https://docs.project-sylvanas.net/dev/api/game-object#set_glowstate-boolean "Direct link to set_glowstate-boolean")

Sets the glowing state of the object.

### Combat and Threat 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#combat-and-threat- "Direct link to Combat and Threat 📃")

### `can_attack(other: game_object) -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#can_attackother-game_object---boolean "Direct link to can_attackother-game_object---boolean")

Determines if the object can attack another object.

### `is_enemy_with(other: game_object) -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_enemy_withother-game_object---boolean "Direct link to is_enemy_withother-game_object---boolean")

Checks if the object is an enemy of another object.

### `is_friend_with(other: game_object) -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_friend_withother-game_object---boolean "Direct link to is_friend_withother-game_object---boolean")

Checks if the object is friendly with another object.

### `get_threat_situation(obj: game_object) -> threat_table`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_threat_situationobj-game_object---threat_table "Direct link to get_threat_situationobj-game_object---threat_table")

Retrieves the threat status relative to another object.

**`threat_table` Properties:**

*   `is_tanking`: Whether the object is tanking.
*   `status`: Threat status (`0` to `3`).
*   `threat_percent`: Threat percentage (`0` to `100`).

### `get_unit_ranged_damage() -> unit_ranged_damage_data`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_unit_ranged_damage---unit_ranged_damage_data "Direct link to get_unit_ranged_damage---unit_ranged_damage_data")

Returns the unit's ranged damage information.

**`unit_ranged_damage_data` Properties:**

*   `speed`: (_number_) Ranged attack speed.
*   `min_damage`: (_number_) Minimum ranged damage.
*   `max_damage`: (_number_) Maximum ranged damage.
*   `pos_buff`: (_integer_) Positive buff modifier count.
*   `neg_buff`: (_integer_) Negative buff modifier count.
*   `percent`: (_number_) Damage percentage modifier.

### Position and Movement 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#position-and-movement- "Direct link to Position and Movement 📃")

### `get_position() -> vec3`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_position---vec3 "Direct link to get_position---vec3")

Gets the current position of the object. See [vec3](https://docs.project-sylvanas.net/dev/api/vector-3)

### `get_rotation() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_rotation---number "Direct link to get_rotation---number")

Retrieves the rotation angle of the object.

### `get_direction() -> vec3`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_direction---vec3 "Direct link to get_direction---vec3")

Gets the directional vector the object is facing. See [vec3](https://docs.project-sylvanas.net/dev/api/vector-3)

### `get_movement_direction() -> vec3`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_movement_direction---vec3 "Direct link to get_movement_direction---vec3")

Gets the directional vector of the object's movement manager. This may differ from `get_direction()` when the object is moving in a direction it is not facing (e.g., strafing or backpedaling).

### `get_movement_speed() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_movement_speed---number "Direct link to get_movement_speed---number")

Returns the current movement speed.

### `get_movement_speed_max() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_movement_speed_max---number "Direct link to get_movement_speed_max---number")

Retrieves the maximum possible movement speed.

### `get_swim_speed_max() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_swim_speed_max---number "Direct link to get_swim_speed_max---number")

Gets the maximum swim speed.

### `get_flight_speed_max() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_flight_speed_max---number "Direct link to get_flight_speed_max---number")

Returns the maximum flight speed.

### `get_glide_speed() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_glide_speed---number "Direct link to get_glide_speed---number")

Returns the current glide speed of the object.

### `get_bounding_radius() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_bounding_radius---number "Direct link to get_bounding_radius---number")

Retrieves the bounding radius of the object.

### `get_height() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_height---number "Direct link to get_height---number")

Returns the height of the object.

### `get_scale() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_scale---number "Direct link to get_scale---number")

Gets the scale factor of the object.

### Health and Power 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#health-and-power- "Direct link to Health and Power 📃")

### `get_health() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_health---number "Direct link to get_health---number")

Retrieves the current health value.

### `get_max_health() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_max_health---number "Direct link to get_max_health---number")

Gets the maximum health value.

### `get_max_health_modifier() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_max_health_modifier---number "Direct link to get_max_health_modifier---number")

Returns any modifiers affecting max health.

### `get_power(power_type: number) -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_powerpower_type-number---number "Direct link to get_powerpower_type-number---number")

Gets the current power for a specified power type.

Refer to [Power Types](https://wowpedia.fandom.com/wiki/Enum.PowerType).

tip

Use the enums power types to check all the possible values. For example:

`---@type enumslocal enums = require("common/enums")local function print_player_fury()    local local_player = core.object_manager.get_local_player()    if not local_player then        return    end    local local_player_power = local_player:get_power(enums.power_type.FURY)    core.log("Local Player Current Fury: " .. tostring(local_player_power))end`

### `get_max_power(power_type: number) -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_max_powerpower_type-number---number "Direct link to get_max_powerpower_type-number---number")

Retrieves the maximum power for a specified power type. Same like the previous function , only that this one returns the maximum possible power that the character can have, instead of the current one.

### `get_xp() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_xp---number "Direct link to get_xp---number")

Returns the current experience points (XP).

#### `get_max_xp() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_max_xp---number "Direct link to get_max_xp---number")

Gets the maximum XP for the current level.

### `get_total_shield() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_total_shield---number "Direct link to get_total_shield---number")

Returns the total absorb shield applied to the game_object.

### `get_total_heal_absorbs() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_total_heal_absorbs---number "Direct link to get_total_heal_absorbs---number")

Returns the total amount of healing that is being absorbed on this game object (i.e., healing that cannot land until the absorb is removed).

### `get_incoming_heals() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_incoming_heals---number "Direct link to get_incoming_heals---number")

Returns the total amount of incoming heals to the game object from all sources.

### `get_incoming_heals_from(source: game_object) -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_incoming_heals_fromsource-game_object---number "Direct link to get_incoming_heals_fromsource-game_object---number")

Returns the amount of incoming heals to the game object specifically from the specified source.

Parameters:

*   **`source`** (_game\_object_) — The source object providing the heal.

### `get_spell_haste() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_spell_haste---number "Direct link to get_spell_haste---number")

Returns the current spell haste percentage of the game object. A value of `8` means 8% haste.

### Casting and Spells 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#casting-and-spells- "Direct link to Casting and Spells 📃")

### `get_active_spell_id() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_spell_id---number "Direct link to get_active_spell_id---number")

Retrieves the spell ID of the spell currently being cast.

### `get_active_spell_cast_start_time() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_spell_cast_start_time---number "Direct link to get_active_spell_cast_start_time---number")

Gets the start time of the active spell cast.

### `get_active_spell_cast_end_time() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_spell_cast_end_time---number "Direct link to get_active_spell_cast_end_time---number")

Retrieves the end time of the active spell cast.

### `get_active_spell_target() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_spell_target---game_object "Direct link to get_active_spell_target---game_object")

Gets the target of the spell currently being cast.

### `get_active_channel_spell_id() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_channel_spell_id---number "Direct link to get_active_channel_spell_id---number")

Retrieves the spell ID of the spell currently being channeled.

### `get_active_channel_cast_start_time() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_channel_cast_start_time---number "Direct link to get_active_channel_cast_start_time---number")

Gets the start time of the active channel spell.

### `get_active_channel_cast_end_time() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_active_channel_cast_end_time---number "Direct link to get_active_channel_cast_end_time---number")

Retrieves the end time of the active channel spell.

### `get_combo_points_target() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_combo_points_target---game_object "Direct link to get_combo_points_target---game_object")

Returns the game object that currently holds the combo points generated by this game object. Useful for rogue and druid scripts to determine which target your combo points are applied to.

### Empower Spells 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#empower-spells- "Direct link to Empower Spells 📃")

### `get_empower_current_stage() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_empower_current_stage---number "Direct link to get_empower_current_stage---number")

Returns the current empower stage of the spell being cast by the game object. Returns `-1` if the object is not currently casting an empower spell.

### `get_empower_stage_duration(index: number) -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_empower_stage_durationindex-number---number "Direct link to get_empower_stage_durationindex-number---number")

Returns the duration (in seconds) of a specific empower stage for the currently cast empower spell.

Parameters:

*   **`index`** (_number_) — The stage index to query.

Returns:_number_ — The duration in seconds for that empower stage.

### Relationships 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#relationships- "Direct link to Relationships 📃")

### `get_owner() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_owner---game_object "Direct link to get_owner---game_object")

Returns the owner of the object (if any).

### `get_pet() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_pet---game_object "Direct link to get_pet---game_object")

Retrieves the pet of the object (if any).

### `get_target() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_target---game_object "Direct link to get_target---game_object")

Gets the current target of the object.

### `get_creator_object() -> game_object`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_creator_object---game_object "Direct link to get_creator_object---game_object")

Retrieves the game object that created the current object (e.g., a player creating a totem or a pet).

### `is_party_member() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#is_party_member---boolean "Direct link to is_party_member---boolean")

Checks if the object is a party member.

### Auras and Effects 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#auras-and-effects- "Direct link to Auras and Effects 📃")

### `get_auras() -> table<buff>`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_auras---tablebuff "Direct link to get_auras---tablebuff")

Retrieves all auras affecting the object.

### `get_buffs() -> table<buff>`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_buffs---tablebuff "Direct link to get_buffs---tablebuff")

Gets all buffs applied to the object. See [buffs](https://docs.project-sylvanas.net/dev/api/buffs)

### `get_debuffs() -> table<buff>`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_debuffs---tablebuff "Direct link to get_debuffs---tablebuff")

Retrieves all debuffs applied to the object. see [debuffs](https://docs.project-sylvanas.net/dev/api/buffs)

**`buff` Properties:**

*   `buff_name`: Name of the buff.
*   `buff_id`: Unique identifier.
*   `count`: Stack count.
*   `expire_time`: When the buff expires.
*   `duration`: Total duration.
*   `type`: Type identifier.
*   `caster`: The object that applied the buff.

### `get_loss_of_control_info() -> loss_of_control_info`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_loss_of_control_info---loss_of_control_info "Direct link to get_loss_of_control_info---loss_of_control_info")

Provides information on any loss of control effects.

**`loss_of_control_info` Properties:**

*   `valid`: Whether the info is valid.
*   `spell_id`: Associated spell ID.
*   `start_time`: Effect start time.
*   `end_time`: Effect end time.
*   `duration`: Total duration.
*   `type`: Type of control loss.
*   `lockout_school`: The school flag that is locked out.

### Items and Inventory 📃[​](https://docs.project-sylvanas.net/dev/api/game-object#items-and-inventory- "Direct link to Items and Inventory 📃")

### `get_item_cooldown(item_id: integer) -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_item_cooldownitem_id-integer---number "Direct link to get_item_cooldownitem_id-integer---number")

Retrieves the cooldown for a specific item.

### `has_item(item_id: integer) -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#has_itemitem_id-integer---boolean "Direct link to has_itemitem_id-integer---boolean")

Checks if the object possesses a specific item.

### `get_item_id() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_item_id---integer "Direct link to get_item_id---integer")

Gets the item id from an item gameobject

### `get_equipped_items() -> table of item_slot_info`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_equipped_items---table-of-item_slot_info "Direct link to get_equipped_items---table-of-item_slot_info")

note

The item_slot info is a table with 2 members:

*   .object (game_object) -> the item itself
*   .slot_id (integer) -> the id of the slot

Check the [Wiki](https://warcraft.wiki.gg/wiki/InventorySlotID) for more info.

tip

Also, check our [Inventory Helper](https://docs.project-sylvanas.net/dev/libraries/mini-libs/pvp-ui) which provides the most important and required functionality in regards to inventory.

### `get_item_at_inventory_slot(integer) -> item_slot_info`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_item_at_inventory_slotinteger---item_slot_info "Direct link to get_item_at_inventory_slotinteger---item_slot_info")

The item_slot_info of the item with at the given slot.

### `get_item_stack_count() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#get_item_stack_count---integer "Direct link to get_item_stack_count---integer")

The stack count of the item.

### Item Enchant Info 🔮[​](https://docs.project-sylvanas.net/dev/api/game-object#item-enchant-info- "Direct link to Item Enchant Info 🔮")

### `item_has_enchant() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#item_has_enchant---boolean "Direct link to item_has_enchant---boolean")

Returns whether the item game object has an enchant applied.

### `item_enchant_id() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#item_enchant_id---integer "Direct link to item_enchant_id---integer")

Returns the enchant ID of the item.

### `item_enchant_expiration() -> number`[​](https://docs.project-sylvanas.net/dev/api/game-object#item_enchant_expiration---number "Direct link to item_enchant_expiration---number")

Returns the expiration time (in seconds) of the enchant on the item.

### `item_enchant_charges() -> integer`[​](https://docs.project-sylvanas.net/dev/api/game-object#item_enchant_charges---integer "Direct link to item_enchant_charges---integer")

Returns the number of remaining charges of the enchant on the item.

### Loot and Interaction 🧹[​](https://docs.project-sylvanas.net/dev/api/game-object#loot-and-interaction- "Direct link to Loot and Interaction 🧹")

### `can_be_looted() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#can_be_looted---boolean "Direct link to can_be_looted---boolean")

Returns whether the game object can be looted.

### `has_loot() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#has_loot---boolean "Direct link to has_loot---boolean")

Returns whether the game object contains loot.

### `can_be_used() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#can_be_used---boolean "Direct link to can_be_used---boolean")

Returns whether the game object can be used (e.g., quest objects, chests).

### `can_be_skinned() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#can_be_skinned---boolean "Direct link to can_be_skinned---boolean")

Returns whether the game object can be skinned.

### `does_bobber_have_fish() -> boolean`[​](https://docs.project-sylvanas.net/dev/api/game-object#does_bobber_have_fish---boolean "Direct link to does_bobber_have_fish---boolean")

Checks if the player's fishing bobber has caught a fish.