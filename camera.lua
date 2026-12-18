local camera = {}
local game = require("game")
local player = require("entity.player")

camera.x, camera.y = 0, 0

function camera.update()
    camera.set_position(player.x, player.y)
end

function camera.set_position(x, y)
    local m = game.level.sti

    local m_width, m_height = m.width * m.tilewidth, m.height * m.tileheight

    camera.x = x -- game.virtual_width / 2
    camera.y = y -- game.virtual_height / 2

    -- Clamping v1 (the actual camera position is the top left corner coordinates)
    -- camera.x = math.max(0, math.min(camera.x, m_width - game.virtual_width))
    -- camera.y = math.max(0, math.min(camera.y, m_height - game.virtual_height))

    -- Clamping ver2
    camera.x = math.max(game.virtual_width / 2, math.min(camera.x, m_width - game.virtual_width / 2))
    camera.y = math.max(game.virtual_height / 2, math.min(camera.y, m_height - game.virtual_height / 2))

    camera.translateX = math.floor(-camera.x + game.virtual_width / 2)
    camera.translateY = math.floor(-camera.y + game.virtual_height / 2)
end

function camera.apply()
    love.graphics.push()
    love.graphics.translate(camera.translateX, camera.translateY)
end

function camera.cancel()
    love.graphics.pop()
end

return camera
