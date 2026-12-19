-- Levels and game management

local map = require("source.map")

-- Entities and objects
local Flag = require("entity.flag")
local player = require("entity.player")
local trampoline = require("entity.trampoline")

local settings = require("settings")

local game = {}

game.virtual_width = 32 * 18
game.virtual_height = 18 * 18

---@type number
game.current_map = settings.start_map or 1

---@type "playing" | "loading" | "ready" Current game status
game.state = "loading"

-- Create the game canva
function game.init_canva()
    game.canva = love.graphics.newCanvas(game.virtual_width, game.virtual_height)
end

function game.load_level()
    if game.world then
        game.world:destroy()
    end

    Flag.clear()
    trampoline.clear()
    Flag.reset()

    game.world = love.physics.newWorld(0, 2500, true)
    game.world:setCallbacks(game.begin_contact, game.end_contact)

    game.spawn()
    game.spawn_entities()
    game.state = "loading"
end

-- Initialize the tile map
function game.spawn()
    local map_dir = "maps/lua/map" .. game.current_map .. ".lua"

    if not love.filesystem.getInfo(map_dir) then
        if settings.debug_mode then
            love.window.showMessageBox(
                "Maybe a w@rning",
                "Cannot find mapfile: " .. map_dir .. ". Fall back to map 1",
                "warning"
            )
            love.timer.step()
        end
        game.current_map = 1
        map_dir = "maps/lua/map" .. game.current_map .. ".lua"
    end
    game.level = map.new(map_dir, game.world)
end

-- Spawn objects and entities ( include the player )
function game.spawn_entities()
    local spawn_layer = game.level.sti.layers.obj
    local player_spawned = false

    for _, entity in ipairs(spawn_layer.objects) do
        if entity.type == "flag" then
            Flag.new(entity.x, entity.y, entity.width, entity.height, game.world)
        end
        if entity.type == "player" then
            player.load(game.world, entity.x, entity.y)
            player_spawned = true
        end
        if entity.type == "trampoline" then
            trampoline.new(entity.x, entity.y, entity.width, entity.height, game.world)
        end
    end
    if not player_spawned and settings.debug_mode then
        love.window.showMessageBox(
            "Debug",
            string.format(
                [[
ERROR: This map does not contain a player spawn point.
In function game.spawn_entities: player_spawned: %s
Current mapfile loaded: map%d.lua
How to fix: Add a layer named "obj", add a point, set its type to "player" and rerun the game.
---
Kagari
]],
                tostring(player_spawned),
                game.current_map
            ),
            "error",
            true
        )
    end
end

function game.update(dt)
    game.world:update(dt)
    game.level:update(dt)
    player.update(dt)
    trampoline.update_all(dt)

    if Flag.touched then
        game.next_level()
    end
end

function game.next_level()
    game.current_map = game.current_map + 1
    game.load_level()
end

-- Select the canva to draw everything put between begin_drawing() and end_drawing()
function game.begin_drawing()
    -- Background color
    love.graphics.clear(0.75, 0.75, 0.75, 1)

    -- Everything should be drawn onto the canva
    love.graphics.setCanvas(game.canva)
    -- Canva's background color
    if game.state == "loading" then
        love.graphics.clear(0.25, 0.75, 1, 1)
    else
        love.graphics.clear(settings.color.canva_bg or { 0.25, 0.75, 1, 1 })
    end
end

-- Draw everything to the main screen
function game.end_drawing()
    local screen_width, screen_height = love.graphics:getDimensions()
    game.scale = math.min(screen_width / game.virtual_width, screen_height / game.virtual_height)
    love.graphics.setCanvas()
    local offset_x = (screen_width - game.virtual_width * game.scale) / 2
    local offset_y = (screen_height - game.virtual_height * game.scale) / 2
    love.graphics.draw(game.canva, 0 + offset_x, 0 + offset_y, 0, game.scale, game.scale)
end

function game.map_draw(tx, ty)
    game.level:draw(tx, ty)

    if settings.debug_mode then
        game.level:draw_map_collision()
    end
end

function game.draw_entities()
    Flag.draw_all_flags()
    trampoline.draw_all()
    player.draw()
end

function game.begin_contact(a, b, contact)
    Flag.all_begin_contact(a, b, contact)
    trampoline.all_begin_contact(a, b, contact)
    player.begin_contact(a, b, contact)
end

function game.end_contact(a, b, contact)
    player.end_contact(a, b, contact)
    trampoline.all_end_contact(a, b, contact)
end

function game.keypressed(key)
    if key == "z" then
        settings.debug_mode = not settings.debug_mode
    end
    player.keypressed(key)
end

return game
