---------------------------------------------------------------
-- Settings in this file override the default configurations --
---------------------------------------------------------------

-- Color data type, including 4 components: R(ed) G(reen) B(lue) A(lpha).
-- The alpha value can be omitted
---@alias Color {r:number , g:number, b:number, a?:number}

return {
    debug_mode = false,

    -- Set the initial map to spawn
    start_map = 3,

    ---@type Color
    obj_hitbox_color = { 0, 1, 0, 1 },
    ---@type Color
    collision_hitbox_color = { 1, 0, 0, 1 },

    color = {
        ---@type Color
        -- Gameplay background color, the dafault color is (0.25, 0.75, 1, 1)
        canva_bg = { 0.25, 0.75, 1, 1 },

        ---@type Color
        -- Loading effect color, the default color is (0.52, 0.33, 0.24)
        load_effect = { 0.52, 0.33, 0.24 },
    },

    player = {
        -- Rectangular hitbox size
        hitbox = {
            width = 16,
            height = 24,
        },

        -- Set multiple jump amount, the default value is 3
        -- multiple_jump = 3,

        -- Set the y velocity of the player when jumping, the default value is 420
        -- jump_amount = 420,
    },

    trampoline = {
        ---@type number
        -- The time that the trampoline stay triggered, the default value is 0.75
        trigger_time = 0.3,

        -- Bouce the player upward, this value is set directly to the Y velocity of the player
        -- The default value is 3 * player.jump_amount
        -- bounce_amount = 420 * 3,
    },
}
