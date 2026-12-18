-- Levels and game management

local map = require("map")
local Flag = require("entity.flag")
local player = require("entity.player")
local settings = require("settings")
local game = {}

game.virtual_width = 32 * 18
game.virtual_height = 18 * 18

---@type number
game.current_map = settings.start_map or 1

---@param world love.World
function game.spawn(world)
    game.level = map.new("maps/lua/map" .. game.current_map .. ".lua", world)
end

-- Create the game canva
function game.init_canva()
    game.canva = love.graphics.newCanvas(game.virtual_width, game.virtual_height)
end

function game.update(dt)
    game.level:update(dt)
    player.update(dt)
end

function game.next_level(world)
    game.current_map = game.current_map + 1
    game.spawn(world)
end

function game.map_draw(tx, ty)
    game.level:draw(tx, ty)

    if settings.debug_mode then
        game.level:draw_map_collision()
    end
end

function game.spawn_entities(world)
    local spawn_layer = game.level.sti.layers.obj
    local player_spawned = false

    if not spawn_layer then
        love.window.showMessageBox(
            string.format(
                [[
WARNING: Your current map: map%d.lua does not have an object layer.
This might prevent the game from creating objects and entities: the flag, player, .. etc
How to fix: add an object layer named "obj", then add a point with type "player" ad the basic requirement
---
Kagari]],
                game.current_map
            ),
            "WARNING"
        )
    else
        for _, entity in ipairs(spawn_layer.objects) do
            if entity.type == "flag" then
                Flag.new(entity.x, entity.y, entity.width, entity.height, world)
            end
            if entity.type == "player" then
                player.load(world, entity.x, entity.y)
                player_spawned = true
            end
        end
    end

    assert(
        player_spawned,
        string.format(
            [[
ERROR: This map does not contain a player spawn point.
In function game.spawn_entities: player_spawned: %s
Current mapfile loaded: map%d.lua
How to fix: Added a layer named "obj", add a point, set its type to "player" and rerun the game.
---
Kagari
]],
            tostring(player_spawned),
            game.current_map
        )
    )
end

function game.draw_entities()
    Flag.draw_all_flags()
    player.draw()
end

function game.begin_contact(a, b, contact)
    Flag.all_begin_contact(a, b, contact)
    player.begin_contact(a, b, contact)
end

function game.end_contact(a, b, contact)
    player.end_contact(a, b, contact)
end

-- Select the canva to draw everything put between begin_drawing() and end_drawing()
function game.begin_drawing()
    -- Background color
    love.graphics.clear(0.75, 0.75, 0.75, 1)

    -- Everything should be drawn onto the canva
    love.graphics.setCanvas(game.canva)
    -- Canva's background color
    love.graphics.clear(0.25, 0.75, 1, 1)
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

function game.keypressed(key)
    if key == "z" then
        settings.debug_mode = not settings.debug_mode
    end
    player.keypressed(key)
end

return game
