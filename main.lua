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

local loading_screen = require("loading_screen")

function love.load()
    game.init_canva()

    game.load_level()
end

function love.update(dt)
    loading_screen.update(dt)

    if game.state == "playing" then
        game.update(dt)
    end
    if game.state ~= "loading" then
        camera.update()
    end
end

function love.draw()
    game.begin_drawing()

    loading_screen.draw_loading_screen()

    if game.state ~= "loading" then
        camera.apply()
        -- Draw all the suff here !

        game.map_draw(camera.translate_x, camera.translate_y)
        game.draw_entities()

        camera.cancel()
    end

    loading_screen.draw_loading_screen()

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
