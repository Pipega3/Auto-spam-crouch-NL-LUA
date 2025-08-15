local events = require 'events'
local ui = require 'ui'

 
local duck_group = ui.create("Auto Duck Spam")

local enable = duck_group:switch("Enable Duck Spam", true)
local disable_in_ladder = duck_group:switch("Disable On Ladder", true)
local duck_down_ticks = duck_group:slider("Duck Down Ticks", 1, 10, 1, 1)
local duck_up_ticks = duck_group:slider("Duck Up Ticks", 1, 10, 2, 1)

 
local next_duck_time = 0
local flip = true
 
events.createmove:set(function(cmd)
    if not enable:get() then return end

    local me = entity.get_local_player()
    if not me then return end

 

    local tick = globals.tickcount

    if tick >= next_duck_time then
        flip = not flip
        next_duck_time = tick + (flip and duck_down_ticks:get() or duck_up_ticks:get())
    end

 
    if flip then
        cmd.buttons = bit.bor(cmd.buttons, 4)  
    else
        cmd.buttons = bit.band(cmd.buttons, bit.bnot(2))
    end
end)
