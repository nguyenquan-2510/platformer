---------------------------------------------------------------
-- Settings in this file override the default configurations --
---------------------------------------------------------------

---@type Settings
return {
    debug_mode = false,

    -- start_map = 1,

    -- obj_hitbox_color = { 0, 1, 0, 1 },

    -- collision_hitbox_color = { 1, 0, 0, 1 },

    color = {
        -- canva_bg = { 0.25, 0.75, 1, 1 },

        -- load_effect = { 0.52, 0.33, 0.24 },
    },

    player = {
        hitbox = {
            width = 16,
            height = 24,
        },

        -- multiple_jump = 3,

        -- jump_amount = 420,
    },

    trampoline = {
        -- trigger_time = 0.75,
        -- bounce_amount = 420 * 3,
    },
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
---@field debug_mode boolean Toggle debug mode. By default, it is disabled
---@field start_map? integer Choose the initial map to spawn, the default is map 1
---@field obj_hitbox_color? Color The color of objects and entities hitboxes in debug mode, the default color is {0, 1, 0, 1}
---@field collision_hitbox_color? Color The color of walls and ground in debug mode, the default color is {1, 0, 0, 1}
---@field color ColorSettings
---@field player PlayerSettings Player settings
---@field trampoline TrampolineSettings Trampoline settings
