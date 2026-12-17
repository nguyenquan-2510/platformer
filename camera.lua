local camera = {}
local game = require("game")
camera.x, camera.y = 0, 0

function camera.set_position(x, y)
    camera.x = x - game.virtual_width / 2
    camera.y = y - game.virtual_height / 2
end

function camera.apply()
    love.graphics.push()
    love.graphics.translate(-camera.x, -camera.y)
end

function camera.cancel()
    love.graphics.pop()
end

return camera
