gdebug.log_info("Lucky Block: base effects")
local mod = game.mod_runtime[game.current_mod]
local storage = game.mod_storage[game.current_mod]

-- Useful variables we will access alot.
local you = gapi.get_avatar()
local last_pos = you:get_pos_ms()

mod.lucky_block_registry["spawn_dog_friend"] = {
    weight = 10,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and find a new best friend!") -- 0 = info
        local coords = who:get_pos_ms()
        local dog_mtype = MtypeId.new("mon_dog_bcollie")
        local doggy = gapi.place_monster_around(dog_mtype, coords, 5)
        gapi.get_map():create_item_at(pos, ItypeId.new("dogfood"), 1 )
    end
}

mod.lucky_block_registry["spawn_shoggoth"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a shoggoth pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local shoggoth_mtype = MtypeId.new("mon_shoggoth")
        local shoggoth = gapi.place_monster_around(shoggoth_mtype, coords, 20)
    end
}

mod.lucky_block_registry["spawn_evolved_mutant"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and an evolved mutant pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local mutant_mtype = MtypeId.new("mon_mutant_evolved")
        local mutant = gapi.place_monster_around(mutant_mtype, coords, 20)
    end
}

mod.lucky_block_registry["spawn_chud_horde"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a horde of C.H.U.D.s pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        for i = 1, 5 do
            local chud_mtype = MtypeId.new("mon_chud")
            local chud = gapi.place_monster_around(chud_mtype, coords, 20)
        end
    end
}

-- Example entry
mod.lucky_block_registry["nothing_happens"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and nothing happens!") -- 0 = info
    end
}
