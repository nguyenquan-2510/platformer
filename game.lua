local game = {}

game.virtual_width = 1920
game.virtual_height = 1080

function game.init_canva()
    game.canva =  love.graphics.newCanvas(game.virtual_width, game.virtual_height)
end

function game.begin_drawing()
    -- Background color
    love.graphics.clear(0, 1, 0, 1)

    love.graphics.setCanvas(game.canva)
    -- Canva's background color
    love.graphics.clear(1, 1, 1, 1)
end

function game.end_drawing()
    local screen_width, screen_height = love.graphics:getDimensions()
    game.scale = math.min(screen_width / game.virtual_width, screen_height / game.virtual_height)
    love.graphics.setCanvas()
    local offset_x = (screen_width - game.virtual_width * game.scale) / 2
    local offset_y = (screen_height - game.virtual_height * game.scale) / 2
    love.graphics.draw(game.canva, 0 + offset_x, 0 + offset_y, 0, game.scale, game.scale)
end

return game