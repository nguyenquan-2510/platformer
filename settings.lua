---------------------------------------------------------------
-- Settings in this file override the default configurations --
---------------------------------------------------------------

-- Put your configurations here
---@type Settings
local Settings = {
    debug_mode = true,
}

if Settings.player then
    if not Settings.player.hitbox then
        Settings.player.hitbox = {}
    end
else
    Settings.player = { hitbox = {} }
end

if Settings.color then
else
    Settings.color = {}
end

if not Settings.trampoline then
    Settings.trampoline = {}
end

return {
    debug_mode = Settings.debug_mode or false,

    start_map = Settings.start_map or 1,

    color = Settings.color,

    obj_hitbox_color = Settings.obj_hitbox_color or { 0, 1, 0, 1 },
    collision_hitbox_color = Settings.collision_hitbox_color or { 1, 0, 0, 1 },

    player = Settings.player,

    trampoline = Settings.trampoline,
}

--- LuaLS annotation, do not delete these lines :)

--- Color type, 3 or 4 numbers in range [0;1]: {r, g, b} or {r, g, b, a}. The alpha Value can be omitted
---@alias Color number[]

---@class PlayerSettings
---@field hitbox? { width: number, height: number } Rectangular hitbox size. The default size is 24 x 24
---@field multiple_jump? integer Multiple jump amount, the default value is 3
---@field jump_amount? integer Y velocity of player when jumping, the default value is 420

---@class TrampolineSettings
---@field trigger_time? number Time that the trampoline stays triggered, the default value is 0.75s
---@field bounce_amount? number Bounce the player upward, set directly to the Y velocity. The default value is 3 * player.jump_amount

---@class ColorSettings
---@field canva_bg? Color Gameplay background color, the default color is {0.25, 0.75, 1, 1}
---@field load_effect? Color Loading effect color, the default color is {0.52, 0.33, 0.24}

---@class Settings
---@field debug_mode? boolean Toggle debug mode. By default, it is disabled
---@field start_map? integer Choose the initial map to spawn, the default is map 1
---@field obj_hitbox_color? Color The color of objects and entities hitboxes in debug mode, the default color is {0, 1, 0, 1}
---@field collision_hitbox_color? Color The color of walls and ground in debug mode, the default color is {1, 0, 0, 1}
---@field color? ColorSettings
---@field player? PlayerSettings Player settings
---@field trampoline? TrampolineSettings Trampoline settings
