Overview[​](https://docs.project-sylvanas.net/dev/api/spellbook#overview "Direct link to Overview")
---------------------------------------------------------------------------------------------------

The `spell_book` module provides a comprehensive set of methods to interact with spells in your scripts. You can use these functions to query spell cooldowns, retrieve spell names, check if a spell is equipped, etc. However, same like with the [Input module](https://docs.project-sylvanas.net/dev/api/input), using the raw functions directly might not be the best idea in most cases. For example, to check if a spell is castable, you would need to first check if the spell is equipped, if the spell is on cooldown, then range... As you can see, this is going to become an annoying task in most of your scripts. To make your life easier and centralize code as much as possible so the amount of bugs is reduced, we developed the [Spell helper module](https://docs.project-sylvanas.net/dev/api/spellbook/helper).

Functions[​](https://docs.project-sylvanas.net/dev/api/spellbook#functions "Direct link to Functions")
------------------------------------------------------------------------------------------------------

### General Functions 📃[​](https://docs.project-sylvanas.net/dev/api/spellbook#general-functions- "Direct link to General Functions 📃")

### `get_specialization_id()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_specialization_id "Direct link to get_specialization_id")

Returns the specialization ID of the local player.

Returns:_number_ — The specialization ID.

note

This function is specially useful to decide whether to load or not your script. Here is an example to properly avoid loading scripts when they are not necessary (for example, your script is for rogues and the user is playing a monk).

`--- this is the HEADER filelocal plugin_info = require("plugin_info")local plugin = {}plugin["name"] = plugin_info.plugin_load_nameplugin["version"] = plugin_info.plugin_versionplugin["author"] = plugin_info.author-- by default, we load the plugin alwaysplugin["load"] = true-- if there is no local player (eg. user injected before being in-game or is in loading screen) then-- we don't load the scriptlocal local_player = core.object_manager.get_local_player()if not local_player then    plugin["load"] = false    return pluginend-- we check if the class that is being played currently matches our script's intended classlocal enums = require("common/enums")local player_class = local_player:get_class()local is_valid_class = player_class == enums.class_id.ROGUEif not is_valid_class then    plugin["load"] = false    return pluginend-- then, we check if the spec id that is being currently played matches our script's intended speclocal player_spec_id = core.spell_book.get_specialization_id()local is_valid_spec_id = player_spec_id == 3if not is_valid_spec_id then    plugin["load"] = false    return pluginendreturn plugin`

* * *

### Cooldowns and Charges ⏳[​](https://docs.project-sylvanas.net/dev/api/spellbook#cooldowns-and-charges- "Direct link to Cooldowns and Charges ⏳")

### `get_global_cooldown()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_global_cooldown "Direct link to get_global_cooldown")

Returns the duration of the global cooldown, which is the time between casting spells.

Returns:_number_ — The global cooldown duration in seconds.

* * *

### `get_spell_cooldown(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_cooldownspell_id "Direct link to get_spell_cooldownspell_id")

Returns the cooldown duration of the specified spell in seconds.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The cooldown duration in seconds.

* * *

### `get_spell_charge(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_chargespell_id "Direct link to get_spell_chargespell_id")

Returns the current number of charges available for the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_integer_ — The current number of charges.

* * *

### `get_spell_charge_max(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_charge_maxspell_id "Direct link to get_spell_charge_maxspell_id")

Returns the maximum number of charges available for the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_integer_ — The maximum number of charges.

* * *

### `get_spell_charge_cooldown_start_time(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_charge_cooldown_start_timespell_id "Direct link to get_spell_charge_cooldown_start_timespell_id")

Returns the start time of the cooldown for a spell's charge.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The timestamp when the cooldown started.

* * *

### `get_spell_charge_cooldown_duration(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_charge_cooldown_durationspell_id "Direct link to get_spell_charge_cooldown_durationspell_id")

Returns the duration of the cooldown for a spell's charge.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The cooldown duration in seconds.

* * *

### Spell Information ℹ️[​](https://docs.project-sylvanas.net/dev/api/spellbook#spell-information-%E2%84%B9%EF%B8%8F "Direct link to Spell Information ℹ️")

### `get_spell_name(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_namespell_id "Direct link to get_spell_namespell_id")

Returns the name of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_string_ — The name of the spell.

* * *

### `get_spell_description(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_descriptionspell_id "Direct link to get_spell_descriptionspell_id")

Retrieves the tooltip text of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_string_ — The tooltip text.

* * *

### `get_buff_description(buff_ptr)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_buff_descriptionbuff_ptr "Direct link to get_buff_descriptionbuff_ptr")

Retrieves the tooltip text of a specific buff.

Parameters:

*   **`buff_ptr`** (_buff_) — The buff object to get the description for.

Returns:_string_ — The buff tooltip text.

* * *

### `get_spells()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spells "Direct link to get_spells")

Returns a table containing all spells and their corresponding IDs.

Returns: table — A table mapping spell IDs to spell names.

* * *

### `has_spell(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#has_spellspell_id "Direct link to has_spellspell_id")

Checks if the specified spell is equipped.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is equipped; otherwise, `false`.

* * *

### `is_spell_learned(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_spell_learnedspell_id "Direct link to is_spell_learnedspell_id")

Determines if the specified spell is learned.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is learned; otherwise, `false`.

Note:_`is\_spell\_learned` is more reliable than `has\_spell` for checking talents._

* * *

### `is_usable_spell(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_usable_spellspell_id "Direct link to is_usable_spellspell_id")

Determines whether the specified spell can be cast at the current moment.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is usable; otherwise, `false`.

* * *

### `is_important_spell(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_important_spellspell_id "Direct link to is_important_spellspell_id")

Checks if a spell is flagged as important.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is flagged as important; otherwise, `false`.

* * *

### `is_current_spell(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_current_spellspell_id "Direct link to is_current_spellspell_id")

Checks if the specified spell is the one currently being cast.

Parameters:

*   **`spell_id`** (_number_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is currently being cast; otherwise, `false`.

* * *

### `spell_has_attribute(spell_id, n, flag)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#spell_has_attributespell_id-n-flag "Direct link to spell_has_attributespell_id-n-flag")

Checks if a spell has a specific attribute flag set.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.
*   **`n`** (_integer_) — The attribute index.
*   **`flag`** (_integer_) — The attribute flag to check.

Returns:_boolean_ — `true` if the spell has the specified attribute; otherwise, `false`.

* * *

### `get_base_spell_id(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_base_spell_idspell_id "Direct link to get_base_spell_idspell_id")

Returns the base (original) spell ID for a given spell. Useful for spells that get replaced by talents or other effects but still share a base identity.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_integer_ — The base spell ID.

* * *

### `get_spell_cast_count(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_cast_countspell_id "Direct link to get_spell_cast_countspell_id")

Returns the current cast count for a spell.

Parameters:

*   **`spell_id`** (_number_) — The ID of the spell.

Returns:_number_ — The cast count.

* * *

### `get_assisted_spell_id(target)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_assisted_spell_idtarget "Direct link to get_assisted_spell_idtarget")

Returns the spell ID that the engine recommends for assisting the given target.

Parameters:

*   **`target`** (_game\_object_) — The target game object.

Returns:_number_ — The assisted spell ID.

* * *

### Spell Costs 💰[​](https://docs.project-sylvanas.net/dev/api/spellbook#spell-costs- "Direct link to Spell Costs 💰")

### `get_spell_costs(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_costsspell_id "Direct link to get_spell_costsspell_id")

Returns a table containing the power cost details of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_table_ — A table containing power cost details.

**`spell_cost` Properties:**

*   `min_cost`: Minimum cost required to cast the spell.
*   `cost`: Standard cost to cast the spell.
*   `cost_per_sec`: Cost per second if the spell is channeled.
*   `cost_type`: Type of resource used (e.g., mana, energy).
*   `required_buff_id`: ID of any buff required to modify the cost.

warning

Do not use this function, as it returns a table that needs to be handled in a specific way. We still provide its functionality, but in general you wouldn't want to use it.

* * *

### Spell Range and Damage 🎯[​](https://docs.project-sylvanas.net/dev/api/spellbook#spell-range-and-damage- "Direct link to Spell Range and Damage 🎯")

### `get_spell_range_data(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_range_dataspell_id "Direct link to get_spell_range_dataspell_id")

Returns a table containing the minimum and maximum range of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_table_ — A table with `min_range` and `max_range`.

**Range Data Properties:**

*   `min_range`: Minimum distance required to cast the spell.
*   `max_range`: Maximum distance within which the spell can be cast.

* * *

### `get_spell_min_range(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_min_rangespell_id "Direct link to get_spell_min_rangespell_id")

Returns the minimum range of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The minimum range.

* * *

### `get_spell_max_range(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_max_rangespell_id "Direct link to get_spell_max_rangespell_id")

Returns the maximum range of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The maximum range.

* * *

### `is_spell_in_range(spell_id, target, caster)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_spell_in_rangespell_id-target-caster "Direct link to is_spell_in_rangespell_id-target-caster")

Checks whether a spell is in range from a specified caster to a target. If `caster` is not provided, it defaults to the local player. If `target` is not provided, it defaults to the current target of the local player.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell to check.
*   **`target`** (_game\_object_, optional) — The target game object to check range against. Defaults to the current target if omitted.
*   **`caster`** (_game\_object_, optional) — The caster game object. Defaults to the local player if omitted.

Returns:_boolean_ — `true` if the target is within range for the specified spell; otherwise, `false`.

* * *

### `get_spell_damage(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_damagespell_id "Direct link to get_spell_damagespell_id")

Retrieves the damage value of the specified spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The damage value.

* * *

### Casting Types 🎭[​](https://docs.project-sylvanas.net/dev/api/spellbook#casting-types- "Direct link to Casting Types 🎭")

### `is_melee_spell(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_melee_spellspell_id "Direct link to is_melee_spellspell_id")

Determines if the specified spell is of melee type.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is melee type; otherwise, `false`.

* * *

### `is_spell_position_cast(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_spell_position_castspell_id "Direct link to is_spell_position_castspell_id")

Checks if the specified spell is a skillshot (position-cast spell).

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_boolean_ — `true` if the spell is a skillshot; otherwise, `false`.

* * *

### `cursor_has_spell()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#cursor_has_spell "Direct link to cursor_has_spell")

Checks if the cursor is currently busy with a skillshot.

Returns:_boolean_ — `true` if the cursor is busy; otherwise, `false`.

* * *

### `get_spell_school(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_schoolspell_id "Direct link to get_spell_schoolspell_id")

Determines the school of magic for a given spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The school of the spell (e.g., arcane, fire, shadow).

* * *

### `get_spell_cast_time(spell_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_spell_cast_timespell_id "Direct link to get_spell_cast_timespell_id")

Returns the cast time required for a specific spell.

Parameters:

*   **`spell_id`** (_integer_) — The ID of the spell.

Returns:_number_ — The spell's cast time in seconds.

* * *

### Talents 🌟[​](https://docs.project-sylvanas.net/dev/api/spellbook#talents- "Direct link to Talents 🌟")

### `get_talent_name(talent_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_talent_nametalent_id "Direct link to get_talent_nametalent_id")

Returns the name of the specified talent.

Parameters:

*   **`talent_id`** (_integer_) — The ID of the talent.

Returns:_string_ — The name of the talent.

* * *

### `get_talent_spell_id(talent_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_talent_spell_idtalent_id "Direct link to get_talent_spell_idtalent_id")

Returns the spell ID associated with the specified talent.

Parameters:

*   **`talent_id`** (_integer_) — The ID of the talent.

Returns:_number_ — The spell ID.

* * *

### Item Functions 🎒[​](https://docs.project-sylvanas.net/dev/api/spellbook#item-functions- "Direct link to Item Functions 🎒")

### `is_item_usable(item_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_item_usableitem_id "Direct link to is_item_usableitem_id")

Checks whether a specific item can be used at the current moment.

Parameters:

*   **`item_id`** (_integer_) — The ID of the item.

Returns:_boolean_ — `true` if the item is usable; otherwise, `false`.

* * *

### `has_item_range(item_id)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#has_item_rangeitem_id "Direct link to has_item_rangeitem_id")

Checks whether an item has a built-in range definition (e.g., targetable items). The engine resolves the item's underlying "use spell" and reports if range data exists.

Parameters:

*   **`item_id`** (_integer_) — The ID of the item.

Returns:_boolean_ — `true` if the item supports range checking; otherwise, `false`.

* * *

### `is_item_in_range(item_id, target)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_item_in_rangeitem_id-target "Direct link to is_item_in_rangeitem_id-target")

Checks whether an item can be used on a target with respect to range. Internally maps the item to its "use spell" and performs a spell range check.

Parameters:

*   **`item_id`** (_integer_) — The ID of the item.
*   **`target`** (_game\_object_, optional) — The target game object. If omitted, the engine may default to the current target.

Returns:_boolean_ — `true` if the target is in range for this item; otherwise, `false`.

* * *

### Pet Functions 🐾[​](https://docs.project-sylvanas.net/dev/api/spellbook#pet-functions- "Direct link to Pet Functions 🐾")

### `get_pet_mode()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_pet_mode "Direct link to get_pet_mode")

Retrieves the current mode of the player's pet.

Returns:_number_ — The pet's current mode (e.g., passive, aggressive).

* * *

### `get_pet_spells()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_pet_spells "Direct link to get_pet_spells")

Returns a table of spells available to the player's pet.

Returns:_table_ — A table containing the pet's spell IDs and names.

* * *

### `get_pet_happiness()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_pet_happiness "Direct link to get_pet_happiness")

Retrieves the current pet happiness information. Returns a table with the pet's happiness level, damage modifier, and loyalty rate.

Returns:_table_ — A table containing the following fields:

**`pet_happiness_data` Properties:**

*   `happiness`: (_integer_) The pet happiness level.
*   `damage_percentage`: (_number_) The pet damage percentage modifier.
*   `loyalty_rate`: (_number_) The pet loyalty rate.

`local pet_data = core.spell_book.get_pet_happiness()if pet_data then    core.log("Happiness: " .. tostring(pet_data.happiness))    core.log("Damage %: " .. tostring(pet_data.damage_percentage))    core.log("Loyalty Rate: " .. tostring(pet_data.loyalty_rate))end`

* * *

### Mounts 🐎[​](https://docs.project-sylvanas.net/dev/api/spellbook#mounts- "Direct link to Mounts 🐎")

### `get_mount_count()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_mount_count "Direct link to get_mount_count")

Returns the total number of mounts available to the player.

Returns:_integer_ — The number of available mounts.

* * *

### `get_mount_info(mount_index)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_mount_infomount_index "Direct link to get_mount_infomount_index")

Returns detailed information about a specific mount.

Parameters:

*   **`mount_index`** (_integer_) — The index of the mount.

Returns:_table|nil_ — A table containing information about the mount, or `nil` if the index is invalid.

**`mount_info` Properties:**

*   `mount_name`: (_string_) The name of the mount.
*   `spell_id`: (_integer_) The spell ID associated with the mount.
*   `mount_id`: (_integer_) The unique ID of the mount.
*   `is_active`: (_boolean_) Whether the mount is currently active.
*   `is_usable`: (_boolean_) Whether the mount is usable.
*   `mount_type`: (_integer_) The type/category of the mount.

* * *

### Totem Functions 🪶[​](https://docs.project-sylvanas.net/dev/api/spellbook#totem-functions- "Direct link to Totem Functions 🪶")

### `get_totem_info(index)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_totem_infoindex "Direct link to get_totem_infoindex")

Returns information about a totem in the given slot.

Parameters:

*   **`index`** (_integer_) — The totem slot index (1–4). Corresponds to the totem slot (e.g., Fire, Earth, Water, Air).

Returns:_table_ — A table containing totem information.

**`totem_info` Properties:**

*   `have_totem`: (_boolean_) Whether the totem exists in this slot.
*   `totem_name`: (_string_) Name of the totem.
*   `start_time`: (_number_) Start time of the totem.
*   `duration`: (_number_) Duration of the totem.

`for i = 1, 4 do    local totem = core.spell_book.get_totem_info(i)    if totem and totem.have_totem then        core.log("Slot " .. i .. ": " .. totem.totem_name .. " (duration: " .. totem.duration .. ")")    endend`

* * *

### Rune Functions (Death Knight) 💀[​](https://docs.project-sylvanas.net/dev/api/spellbook#rune-functions-death-knight- "Direct link to Rune Functions (Death Knight) 💀")

### `get_rune_type(index)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_rune_typeindex "Direct link to get_rune_typeindex")

Returns the type of the rune at the given index.

Parameters:

*   **`index`** (_integer_) — The rune index.

Returns:_integer_ — The rune type: `1` = Blood, `2` = Unholy, `3` = Frost, `4` = Death.

* * *

### `is_rune_slot_active(index)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_rune_slot_activeindex "Direct link to is_rune_slot_activeindex")

Checks if the rune at the given index is currently active (not on cooldown).

Parameters:

*   **`index`** (_integer_) — The rune index.

Returns:_boolean_ — `true` if the rune is active; otherwise, `false`.

* * *

### `get_rune_info(slot)`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_rune_infoslot "Direct link to get_rune_infoslot")

Retrieves detailed cooldown information for the rune in the given slot.

Parameters:

*   **`slot`** (_integer_) — The rune slot (1–6).

Returns:_table_ — A table containing rune cooldown info.

**`rune_info` Properties:**

*   `start`: (_number_) Cooldown start time in seconds.
*   `duration`: (_number_) Cooldown duration in seconds.
*   `ready`: (_boolean_) `true` if the rune is ready to use.

`for slot = 1, 6 do    local rune = core.spell_book.get_rune_info(slot)    local rune_type = core.spell_book.get_rune_type(slot)    if rune.ready then        core.log("Rune " .. slot .. " (type " .. rune_type .. ") is ready!")    endend`

* * *

### Power Regeneration ⚡[​](https://docs.project-sylvanas.net/dev/api/spellbook#power-regeneration- "Direct link to Power Regeneration ⚡")

### `get_base_power_regen()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_base_power_regen "Direct link to get_base_power_regen")

Retrieves the base (out-of-combat) power regeneration rate of the local player. This represents the passive regeneration rate when not casting or using abilities.

Returns:_number_ — The base power regeneration per second.

* * *

### `get_casting_power_regen()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#get_casting_power_regen "Direct link to get_casting_power_regen")

Retrieves the power regeneration rate of the local player while casting. This may differ from the base regen due to talents, buffs, or class mechanics.

Returns:_number_ — The casting power regeneration per second.

* * *

### `is_player_in_control()`[​](https://docs.project-sylvanas.net/dev/api/spellbook#is_player_in_control "Direct link to is_player_in_control")

Determines if the player is currently in full control of their character (not stunned, feared, or incapacitated).

Returns:_boolean_ — `true` if the player is in control; otherwise, `false`.