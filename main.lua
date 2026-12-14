-- Remember that all the calcalations should
-- be done with virtual w and h
-- which we can take from game.canva:getDimensions()
----------------------------------------------------

-- Game configs
love.graphics.setDefaultFilter("nearest", "nearest")
love.window.setMode(1280, 720, {fullscreen=false, resizable=true})

local game = require "game"
local player = require "mob.player"

function love.load()
    game.init_canva()
    player.load()
end

function love.update(dt)
    player.update(dt)
end

function love.draw()
    game.begin_drawing()
    -- Draw all the suff here !
    player.draw()
    game.end_drawing()
end