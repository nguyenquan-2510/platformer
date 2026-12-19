-- Remember that all the calcalations should
-- be done with virtual w and h
-- which we can take from game.canva:getDimensions()
----------------------------------------------------

-- Game configs
love.graphics.setDefaultFilter("nearest", "nearest")
love.window.setMode(1280, 720, { fullscreen = false, resizable = true })
love.window.setTitle("[LOVE2D] Platformer v1.0")
local game_icon = love.image.newImageData("assets/icon.png")
love.window.setIcon(game_icon)
--------

local game = require("game")
local camera = require("camera")

s = {
    w = 0,
    update = function(self, dt)
        self.w = self.w + 1000 * dt
        if self.w > game.canva:getWidth() then
            game.state = "ready"
        end
    end,
}

function love.load()
    game.init_canva()

    game.load_level()
end

function love.update(dt)
    if game.state == "loading" then
        s:update(dt)
    end

    if game.state == "playing" then
        game.update(dt)
    end
    if game.state ~= "loading" then
        camera.update()
    end
end

function love.draw()
    game.begin_drawing()
    if game.state == "loading" then
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.rectangle("fill", 0, 0, s.w, game.canva:getHeight())
        love.graphics.setColor(1, 1, 1, 1)
    else
        camera.apply()
        -- Draw all the suff here !

        game.map_draw(camera.translate_x, camera.translate_y)
        game.draw_entities()

        camera.cancel()
    end

    game.end_drawing()
end

function love.keypressed(key)
    if game.state == "playing" then
        game.keypressed(key)
    end

    if key == "q" then
        if game.state == "playing" then
            game.state = "loading"
        elseif game.state == "loading" then
            game.state = "ready"
        elseif game.state == "ready" then
            game.state = "playing"
        end
    end
end

function begin_contact(a, b, contact)
    game.begin_contact(a, b, contact)
end

function end_contact(a, b, contact)
    game.end_contact(a, b, contact)
end
