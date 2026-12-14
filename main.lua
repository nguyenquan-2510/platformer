-- Remember that all the calcalations should
-- be done with virtual w and h
-- which we can take from game.canva:getDimensions()
----------------------------------------------------

-- Game configs
love.graphics.setDefaultFilter("nearest", "nearest")
love.window.setMode(1280, 720, {fullscreen=false, resizable=true})

local game = require "game"
local player = require "mob.player"
local map = require "map"


function love.load()
    WORLD = love.physics.newWorld(0, 0, true)
    game.init_canva()
    player.load()
    MAP1 = map.new(nil, WORLD)
end

function love.update(dt)
    MAP1:update(dt)
    player.update(dt)
end

function love.draw()
    game.begin_drawing()
    -- Draw all the suff here !
    MAP1:draw()
    player.draw()
    game.end_drawing()
end