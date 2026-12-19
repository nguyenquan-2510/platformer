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

function love.load()
    game.init_canva()

    game.load_level()
end

function love.update(dt)
    if game.state == "playing" and game.can_play then
        game.update(dt)

        camera.update()
    end
end

function love.draw()
    game.begin_drawing()
    if game.state == "playing" then
        camera.apply()
        -- Draw all the suff here !

        game.map_draw(camera.translate_x, camera.translate_y)
        game.draw_entities()

        camera.cancel()
    end

    game.end_drawing()
end

function love.keypressed(key)
    if game.state == "playing" and game.can_play then
        game.keypressed(key)
    end

    if key == "q" then
        game.state = (game.state == "playing") and "loading" or "playing"
    end

    if key == "e" then
        game.can_play = not game.can_play
    end
end

function begin_contact(a, b, contact)
    game.begin_contact(a, b, contact)
end

function end_contact(a, b, contact)
    game.end_contact(a, b, contact)
end
