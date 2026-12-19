local game = require("game")

local load = {}

load.w = 0

function load.update(dt)
    if game.state == "loading" then
        load.w = load.w + 1000 * dt
        if load.w > game.canva:getWidth() then
            load.w = game.canva:getWidth()
            game.state = "ready"
        end
    end
    if game.state == "ready" then
        load.w = load.w - 1000 * dt
        if load.w < 0 then
            load.w = 0
            game.state = "playing"
        end
    end
end

function load.draw_loading_screen()
    if game.state == "loading" then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle("fill", 0, 0, load.w, game.canva:getHeight())
        local y = 18
        for i = 1, tonumber(game.virtual_height / 36), 1 do
            y = y + 36 * (i - 1)
            love.graphics.circle("fill", load.w, y, 18)
        end
        love.graphics.setColor(1, 1, 1, 1)
    end
    if game.state == "ready" then
        love.graphics.setColor(0.25, 0.75, 1, 1)
        love.graphics.rectangle("fill", game.canva:getWidth(), 0, -load.w, game.canva:getHeight())
        love.graphics.setColor(1, 1, 1, 1)
    end
end

return load
