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
    -- World initialization
    WORLD = love.physics.newWorld(0, 2500, true)
    WORLD:setCallbacks(begin_contact, end_contact, pre_solve)

    game.init_canva()

    game.spawn(WORLD)
    game.spawn_entities(WORLD)
end

function love.update(dt)
    WORLD:update(dt)
    game.update(dt, WORLD)

    camera.update()
end

function love.draw()
    game.begin_drawing()

    camera.apply()

    -- Draw all the suff here !
    game.map_draw(camera.translateX, camera.translateY)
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

function pre_solve(a, b, contact) end
