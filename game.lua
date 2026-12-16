-- Levels and game management

local map = require("map")
local player = require("mob.player")
local game = {}

game.virtual_width = 32 * 18
game.virtual_height = 18 * 18
game.current_map = 1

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
end

-- Select the canva to draw everything put between begin_drawing() and end_drawing()
function game.begin_drawing()
    -- Background color
    love.graphics.clear(0, 1, 0, 1)

    -- Everything should be drawn onto the canva
    love.graphics.setCanvas(game.canva)
    -- Canva's background color
    love.graphics.clear(1, 1, 1, 1)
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

return game
