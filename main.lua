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
    game.update(dt)

    camera.update()
end

function love.draw()
    game.begin_drawing()

    camera.apply()

    -- Draw all the suff here !
    game.map_draw(camera.translate_x, camera.translate_y)
    game.draw_entities()

    camera.cancel()

    game.end_drawing()
end

function love.keypressed(key)
    game.keypressed(key)
end

function begin_contact(a, b, contact)
    game.begin_contact(a, b, contact)
end

function end_contact(a, b, contact)
    game.end_contact(a, b, contact)
end
