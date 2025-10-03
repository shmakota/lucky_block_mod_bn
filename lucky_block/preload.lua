gdebug.log_info("Lucky Block: preload")
local mod = game.mod_runtime[game.current_mod]
local storage = game.mod_storage[game.current_mod]

-- Register our item use function
game.iuse_functions["LUCKY_BLOCK"] = function(...) 
    return mod.open_lucky_block_iuse(...) 
end
-- Register our item use function
game.iuse_functions["LUCKY_BLOCK_CHECK"] = function(...) 
    return mod.check_lucky_block_iuse(...) 
end