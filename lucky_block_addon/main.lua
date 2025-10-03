gdebug.log_info("Lucky Block Addon: main")
local mod = game.mod_runtime[game.current_mod]
local main_mod = game.mod_runtime["lucky_block"]

-- Another example
main_mod.lucky_block_registry["modded"] = {
    weight = 10,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "Modded function called!")
    end
}