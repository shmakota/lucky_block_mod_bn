gdebug.log_info("Lucky Block: main")
local mod = game.mod_runtime[game.current_mod]
local storage = game.mod_storage[game.current_mod]

-- If it doesn't exist yet, create it
mod.lucky_block_registry = {}

-- Stored in here for organization.
local base_effects = require("lucky_block_effects")

function mod.open_lucky_block_iuse(params)
    local who = params.user
    local item = params.item
    local pos = params.pos
    local registry = mod.lucky_block_registry
    if not registry then return end

    -- Safely read luck (defaults to 0 if unset)
    -- local raw_luck = item:get_var("luck") or ""
    local luck = item:get_var_num( "lucky_block_luck", gapi.rng(-10, 10) )

    -- Calculate effective weights
    local total_weight = 0
    local weighted_entries = {}

    for _, entry in pairs(registry) do
        if type(entry) == "table" then
            local base = entry.weight or 1
            local bias = entry.luck_bias or 0

            -- adjust weight by luck
            local effective = base + math.floor((luck * bias) / 100)
            if effective < 0 then effective = 0 end

            total_weight = total_weight + effective
            table.insert(weighted_entries, {entry = entry, weight = effective})
        else
            gapi.add_msg(5, "Invalid lucky block entry (expected table, got " .. type(entry) .. ")")
        end
    end

    if total_weight == 0 then
        gapi.add_msg(MsgType.warning, "and nothing happens! (ERROR)") -- 4 = warning
        return 0
    end

    gapi.add_msg(MsgType.mixed, "You smash the lucky block...") -- 3 = mixed

    -- Weighted roll
    local roll = math.random(1, total_weight)
    for _, data in ipairs(weighted_entries) do
        roll = roll - data.weight
        if roll <= 0 then
            if data.entry.action then
                data.entry.action(who, item, pos)
                return 1
            else
                gapi.add_msg(MsgType.error, "Lucky block entry missing .action") -- 5 = error
                return 0
            end
        end
    end

    return 0
end

function mod.check_lucky_block_iuse(who, item, pos)
    local luck = item:get_var_num( "lucky_block_luck", 0 )
    
    if luck == 0 then
        local new_num = gapi.rng(-10, 10)
        luck = new_num
        item:set_var_num( "lucky_block_luck", new_num )
        item:set_var_str( "item_label", "lucky block (" .. tostring( luck ) .. " luck)" )
    end

    gapi.add_msg(MsgType.info, "This lucky block's luck value is " .. tostring(luck) .. "." ) -- 3 = mixed
    return 0
end
