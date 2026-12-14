-- The player
local player = {}

local img = love.graphics.newImage("assets/character.png")

function player.load()
    player.x = 100
    player.y = 100
    player.height = 100
    player.width = 24
    player.height = 24
    
    -- Create animation frames
    player.animation = {}
    player.animation.idle = { frames = {}, total = 1 }
    player.animation.run = { frames = {}, total = 2 }
    player.animation.interval = 0.2
    player.animation.list = {"idle", "run"}
    for id, state in ipairs(player.animation.list) do
        local counter = 0
        local cut_x = counter * player.width
        for k = 1, player.animation[state].total do
            local frame = love.graphics.newQuad(cut_x, 0, player.width, player.height, img)
            player.animation[state].frames[k] = frame
            counter = counter + 1
            cut_x = counter * player.width
        end
    end

    player.current_state = player.animation.list[2]
    player.animation.frame_id = 1
    player.animation.current = player.animation[player.current_state].frames[player.animation.frame_id]
end

function player.update(dt)
    player.animate(dt)
end

local time = 0
player.animate = function (dt)
    time = time + dt
    if time >= player.animation.interval then
        time = time - player.animation.interval
        player.animation.frame_id = player.animation.frame_id +1
        if player.animation.frame_id > player.animation[player.current_state].total then
            player.animation.frame_id = 1
        end
        player.animation.current = player.animation[player.current_state].frames[player.animation.frame_id]
    end
end

function player.draw()
    love.graphics.draw(img, player.animation.current, player.x, player.y)
end

return player