-- Remember that all the calcalations should
-- be done with virtual w and h
-- which we can take from game.canva:getDimensions()

love.window.setMode(1280, 720, {fullscreen=false, resizable=true})

local game = require "game"

function love.load()
    game.init_canva()
end

function love.update(dt)
end

function love.draw()
    game.begin_drawing()
    game.end_drawing()
end