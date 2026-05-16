gdebug.log_info("Lucky Block: base effects")
local mod = game.mod_runtime[game.current_mod]
local storage = game.mod_storage[game.current_mod]

-- Useful variables we will access alot.
local you = gapi.get_avatar()
local last_pos = you:get_pos_ms()


-- Register lucky block effects here.
-- Each effect needs a unique string ID, a weight (higher = more common), a luck_bias (-100 to 100, higher = more likely with good luck), and an action function.
mod.lucky_block_registry["spawn_dog_friend"] = {
    weight = 10,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and find a new best friend!") -- 0 = info
        local coords = who:get_pos_ms()
        local dog_mtype = MonsterTypeId.new("mon_dog_bcollie")
        local doggy = gapi.place_monster_around(dog_mtype, coords, 5)
        gapi.get_map():create_item_at(pos, ItypeId.new("dog_whistle"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("dogfood"), 1 )
    end
}

mod.lucky_block_registry["spawn_shoggoth"] = {
    weight = 2,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a shoggoth pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local shoggoth_mtype = MonsterTypeId.new("mon_shoggoth")
        local mutant = gapi.place_monster_around(mutant_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["spawn_chickenbot"] = {
    weight = 2,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a chickenbot pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local chickenbot_mtype = MonsterTypeId.new("mon_chickenbot")
        local mutant = gapi.place_monster_around(mutant_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["spawn_evolved_mutant"] = {
    weight = 2,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and an evolved mutant pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local mutant_mtype = MonsterTypeId.new("mon_mutant_evolved")
        local mutant = gapi.place_monster_around(mutant_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["spawn_fungal_juggernaut"] = {
    weight = 2,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a fungal juggernaut pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local mutant_mtype = MonsterTypeId.new("mon_skeleton_hulk_fungus")
        local mutant = gapi.place_monster_around(mutant_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["spawn_triffid_queen"] = {
    weight = 2,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a triffid queen pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local mutant_mtype = MonsterTypeId.new("mon_triffid_queen")
        local mutant = gapi.place_monster_around(mutant_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["spawn_chud_horde"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a horde of C.H.U.D.s pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        for i = 1, 5 do
            local chud_mtype = MonsterTypeId.new("mon_chud")
            local chud = gapi.place_monster_around(chud_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
    end
}

mod.lucky_block_registry["spawn_zombie_horde"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a horde of zombies pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        for i = 1, 5 do
            local zombie_mtype = MonsterTypeId.new("mon_zombie")
            local zombie = gapi.place_monster_around(zombie_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
    end
}

mod.lucky_block_registry["spawn_skeleton_horde"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a horde of skeletons pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        for i = 1, 5 do
            local skeleton_mtype = MonsterTypeId.new("mon_skeleton")
            local skeleton = gapi.place_monster_around(skeleton_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
    end
}

mod.lucky_block_registry["spawn_feral_maid_horde"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a horde of feral maids pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        for i = 1, 2 do
            local maid_mtype = MonsterTypeId.new("mon_feral_maid_broom")
            local maid = gapi.place_monster_around(maid_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
        for i = 1, 2 do
            local maid_mtype = MonsterTypeId.new("mon_feral_maid_candlestick")
            local maid = gapi.place_monster_around(maid_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
        for i = 1, 2 do
            local maid_mtype = MonsterTypeId.new("mon_feral_maid_knife")
            local maid = gapi.place_monster_around(maid_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
        end
    end
}

mod.lucky_block_registry["nothing_happens"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and nothing happens!") -- 0 = info
    end
}

mod.lucky_block_registry["body_pillow"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a body pillow appears!") -- 0 = info
        gapi.get_avatar():add_item_with_id(ItypeId.new("bodypillow"), 1 )
    end
}

mod.lucky_block_registry["fruit_rain"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a katana appears in your hand while fruit rains down from above! You know what to do.")
        you:add_item_with_id(ItypeId.new("katana"), 1 )
        local map = gapi.get_map()
        local fruits = { ItypeId.new("apple"), ItypeId.new("orange"), ItypeId.new("banana"), ItypeId.new("pineapple") }
        for i = 1, 6 do
            local fruit = fruits[math.random(#fruits)]
            pos.z = 10
            local offset = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
            map:create_item_at(pos + offset, fruit, 1 )
        end
    end
}

mod.lucky_block_registry["drug_stash"] = {
    weight = 2,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a drug stash appears! (GEEKED UP PLAYING XBOX ALL DAY)")
        local map = gapi.get_map()
        local drugs = { ItypeId.new("heroin"), ItypeId.new("coke"), ItypeId.new("meth"), ItypeId.new("weed"), ItypeId.new("tobacco") }
        for i = 1, 6 do
            local drug = drugs[math.random(#drugs)]
            local offset = TripointRelMs.new(gapi.rng(-1, 1), gapi.rng(-1, 1), 0)
            map:create_item_at(pos + offset, drug, gapi.rng(5, 20) )
        end
    end
}

mod.lucky_block_registry["spawn_bee_swarm"] = {
    weight = 10,
    luck_bias = -5,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a swarm of giant bees pops out!")
        for i = 1, 6 do
            local bee_mtype = MonsterTypeId.new("mon_bee")
            gapi.place_monster_around(bee_mtype, who:get_pos_ms(), 5)
        end
    end
}

mod.lucky_block_registry["healing_light"] = {
    weight = 10,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a strong light beams down from above, healing you!")
        gapi.get_avatar():healall(gapi.rng(10, 30))
    end
}

mod.lucky_block_registry["power_armor"] = {
    weight = 2,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a suit of power armor appears!")
        local armor_item = ItypeId.new("power_armor_light")
        local helm_item = ItypeId.new("power_armor_helmet_light")
        gapi.get_map():create_item_at(pos, armor_item, 1 )
        gapi.get_map():create_item_at(pos, helm_item, 1)
    end
}

mod.lucky_block_registry["firefighter"] = {
    weight = 2,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a suit of power armor appears!")
        local coat_item = ItypeId.new("bunker_coat")
        local pants_item = ItypeId.new("bunker_pants")
        gapi.get_map():create_item_at(pos, coat_item, 1 )
        gapi.get_map():create_item_at(pos, pants_item, 1)
    end
}

mod.lucky_block_registry["hotdog_rain"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and hotdogs rain from above!")
        local map = gapi.get_map()
        for i = 1, 32 do
            local hotdog = ItypeId.new("hotdogs_cooked")
            local offset = TripointRelMs.new(gapi.rng(-1, 1), gapi.rng(-1, 1), 0)
            map:create_item_at(pos + offset, hotdog, gapi.rng(5, 20) )
        end
    end
}

mod.lucky_block_registry["kaiju_footstep"] = {
    weight = 10,
    luck_bias = -5,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and the ground shakes violently! You hear a massive roar in the distance...")
    end
}

mod.lucky_block_registry["spawn_cat_friend"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and find a new best friend!") -- 0 = info
        local coords = who:get_pos_ms()
        local cat_mtype = MonsterTypeId.new("mon_cat")
        local kitty = gapi.place_monster_around(cat_mtype, coords, 5)
        gapi.get_map():create_item_at(pos, ItypeId.new("catfood"), 1 )
    end
}

mod.lucky_block_registry["portal_spawn"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a portal appears near you!")
        gapi.get_map():set_trap_at(pos+TripointRelMs.new(gapi.rng(-2, 2), gapi.rng(-2, 2), 0), TrapIntId.new(TrapId.new("tr_portal")))
    end
}

mod.lucky_block_registry["clown"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and a clown outfit appears!")
        gapi.get_map():create_item_at(pos, ItypeId.new("airhorn"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("clown_wig"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("clown_suit"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("clown_nose"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("clownshoes"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("balloon"), 1 )
    end
}

mod.lucky_block_registry["bondage"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and a BDSM set appears!")
        gapi.get_map():create_item_at(pos, ItypeId.new("bondage_suit"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("bondage_mask"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("boots"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("leather_belt"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("matches"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("candle"), 1 )
    end
}

mod.lucky_block_registry["furry"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and a fursuiter set appears!")
        gapi.get_map():create_item_at(pos, ItypeId.new("wolfsuit"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("thermal_cooling_suit"), 1 )
    end
}

mod.lucky_block_registry["money"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and it starts raining money bundles from above!")
        local map = gapi.get_map()
        local offset = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
        gapi.get_map():create_item_at(pos + offset, ItypeId.new("money_bundle"), gapi.rng(1, 100))
    end
}

mod.lucky_block_registry["gamba"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and an ATM and slot machine appear nearby!")
        local map = gapi.get_map()
        local offset = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
        gapi.get_map():set_ter_at(pos + offset, TerIntId.new( TerId.new( "t_slot_machine" ) ) )
        local offset2 = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
        gapi.get_map():set_ter_at(pos + offset2, TerIntId.new( TerId.new( "t_atm" ) ) )
    end
}

mod.lucky_block_registry["dancing_pole"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and a dancing pole appears nearby!")
        local map = gapi.get_map()
        local offset = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
        gapi.get_map():set_furn_at(pos + offset, FurnIntId.new( FurnId.new( "f_dancing_pole" ) ) )
    end
}

mod.lucky_block_registry["anvil_drop"] = {
    weight = 1,
    luck_bias = -30,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and an anvil falls from above!")
        local map = gapi.get_map()
        local offset = TripointRelMs.new(gapi.rng(-4, 4), gapi.rng(-4, 4), 0)
        if offset == pos then
            local skill = gapi.get_avatar():get_skill_level(SkillId.new("dodge"))
            
            -- Clamp skill to below 10, just to be safe
            if skill > 10 then skill = 10 end

            -- Convert skill into a chance percentage
            local successChance = skill / 10  -- 0.0 to 1.0

            -- Roll a random number from 0.0 to 1.0
            local roll = math.random()

            if roll <= successChance then
                gapi.add_msg(MsgType.good, "You dodge the anvil!")
            else
                gapi.add_msg(MsgType.bad, "The anvil falls directly on top of you!")
                gapi.get_avatar():set_all_parts_hp_cur(0)
            end
            
        end
        gapi.get_map():create_item_at(pos + offset, ItypeId.new("anvil"), 1 )
    end
}

mod.lucky_block_registry["attention"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and feel like you are being watched!")
        gapi.get_avatar():add_effect(EffectTypeId.new("attention"), TimeDuration.from_hours(1))
    end
}

mod.lucky_block_registry["spawn_horse_friend"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and find a new steed!") -- 0 = info
        local coords = who:get_pos_ms()
        local horse_mtype = MonsterTypeId.new("mon_horse")
        local horse = gapi.place_monster_around(horse_mtype, coords, 5)
        gapi.get_map():create_item_at(pos, ItypeId.new("horse_tack"), 1 )
        gapi.get_map():create_item_at(pos, ItypeId.new("cattlefodder"), 1 )
    end
}

mod.lucky_block_registry["spawn_haulerbot_friend"] = {
    weight = 10,
    luck_bias = 20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and find a new robotic steed!") -- 0 = info
        local coords = who:get_pos_ms()
        local horse_mtype = MonsterTypeId.new("mon_haulerbot")
        local horse = gapi.place_monster_around(horse_mtype, coords, 5)
        gapi.get_map():create_item_at(pos, ItypeId.new("id_military"), 1 )
    end
}

mod.lucky_block_registry["spawn_mininuke_hack"] = {
    weight = 1,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a mininuke hack pops out!") -- 0 = info
        local coords = who:get_pos_ms()
        local mininuke_mtype = MonsterTypeId.new("mon_mininuke_hack")
        local hack = gapi.place_monster_around(mininuke_mtype, coords+TripointRelMs.new(gapi.rng(-10, 10), gapi.rng(-10, 10), 0), 20)
    end
}

mod.lucky_block_registry["blinkie_rain"] = {
    weight = 10,
    luck_bias = 10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and blinkies rain from above!")
        local map = gapi.get_map()
        for i = 1, 32 do
            local blinkie = ItypeId.new("blinkie")
            local offset = TripointRelMs.new(gapi.rng(-1, 1), gapi.rng(-1, 1), 0)
            map:create_item_at(pos + offset, blinkie, gapi.rng(5, 20) )
        end
    end
}

mod.lucky_block_registry["beartrap_rain"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and beartraps rain from above!")
        local map = gapi.get_map()
        for i = 1, 5 do
            gapi.get_map():set_trap_at(pos+TripointRelMs.new(gapi.rng(-2, 2), gapi.rng(-2, 2), 0), TrapIntId.new(TrapId.new("tr_beartrap")))
        end
    end
}

mod.lucky_block_registry["budget_insuls"] = {
    weight = 10,
    luck_bias = 0,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.good, "and a pair of budget insuls appears! Go get em, tider!")
        local map = gapi.get_map()
        gapi.get_map():create_item_at(pos, ItypeId.new("gloves_rubber"), 1 )
    end
}

mod.lucky_block_registry["blind"] = {
    weight = 1,
    luck_bias = -30,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.bad, "and you lose your sight for a little bit!")
        gapi.get_avatar():add_effect(EffectTypeId.new("blind"), TimeDuration.from_hours(1))
    end
}

mod.lucky_block_registry["hallu"] = {
    weight = 1,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and nothing happens...") -- imply nothing happens, but use different punctuation
        gapi.get_avatar():add_effect(EffectTypeId.new("hallu"), TimeDuration.from_hours(1))
    end
}

mod.lucky_block_registry["vomit_rock"] = {
    weight = 10,
    luck_bias = -10,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and vomit up a rock!") -- imply nothing happens, but use different punctuation
        gapi.get_avatar():vomit()
        gapi.get_map():create_item_at(pos, ItypeId.new("rock"), 1 )
    end
}

mod.lucky_block_registry["fire"] = {
    weight = 10,
    luck_bias = -20,
    action = function(who, item, pos)
        gapi.add_msg(MsgType.info, "and it lights on fire!") -- imply nothing happens, but use different punctuation
        gapi.get_map():add_field_at(pos, FieldTypeIntId.new(FieldTypeId.new("fd_flame_burst") ), 3, TimeDuration.from_minutes( 30 ) )
    end
}
