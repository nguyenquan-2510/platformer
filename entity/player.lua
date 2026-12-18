local settings = require("settings")
-- The player
local player = {}

local img = love.graphics.newImage("assets/character.png")

-- Callback function
function player.load(world, x, y)
    -- General properties
    player.spawn_X, player.spawn_Y = x, y
    player.x = player.spawn_X
    player.y = player.spawn_Y

    -- Animation size, the hitbox size is stored in the player.physics.hitbox table
    player.width = 24
    player.height = 24

    player.rotation = 0
    player.scale_x = 1
    player.scale_y = 1
    player.toggle_spawn = false

    -- Create animation frames
    player.animation = {}

    player.animation.timer = 0
    player.animation.interval = 0.2

    player.animation.idle = { frames = {}, total = 1 }
    player.animation.run = { frames = {}, total = 2 }

    player.animation.list = { "idle", "run" }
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

    ---@type "run" | "idle"
    player.current_state = "idle"
    player.animation.frame_id = 1
    player.animation.current = player.animation[player.current_state].frames[player.animation.frame_id]

    -- Movement stuff
    player.vx, player.vy = 0, 0
    player.max_speed = 150 -- For vx, vy limit
    player.acceleration = 900
    player.gravity = 1600
    player.friction = 1200
    player.jump_amount = 420

    -- Physics declaration
    player.physics = {}

    player.physics.hitbox = { width = settings.player.hitbox.width or 24, height = settings.player.hitbox.height or 24 }

    player.physics.body = love.physics.newBody(world, player.x, player.y, "dynamic")
    player.physics.shape = love.physics.newRectangleShape(player.physics.hitbox.width, player.physics.hitbox.height)
    player.physics.fixture = love.physics.newFixture(player.physics.body, player.physics.shape)

    -- Physical body properties
    player.physics.fixture:setFriction(0)
    player.physics.body:setGravityScale(0)
    player.physics.body:setFixedRotation(true)

    -- Useful properties
    player.on_ground = false

    player.set_multiple_jump = settings.player.multiple_jump or 3
    player.maximum_jumps = player.set_multiple_jump
    player.jumps_left = 0

    player.last_yVelocity = 0
end

function player.update(dt)
    player.animate(dt)
    player.move(dt)

    player.check_falling()

    if player.toggle_spawn then
        player.spawn()
    end
end

function player.draw()
    local ox, oy = player.width / 2, player.height / 2
    love.graphics.draw(
        img,
        player.animation.current,
        player.x,
        player.y,
        player.rotation,
        player.scale_x,
        player.scale_y,
        ox,
        oy
    )

    -- Player hitbox
    player.draw_player_hitbox()
end

-- Note that the Z key is used to toggle debug mode
function player.keypressed(key)
    if key == "up" or key == "w" then
        player.jump()
    end

    -- Check spawn function
    if key == "x" then
        player.toggle_spawn = true
    end
end

-- Methods
player.animate = function(dt)
    -- Set animation state
    local state = player.vx ~= 0 and "run" or "idle"
    if state ~= player.current_state then
        player.current_state = state
        player.animation.frame_id = 1
        player.animation.current = player.animation[state].frames[1]
        player.animation.timer = 0
    end
    player.animation.timer = player.animation.timer + dt
    if player.animation.timer >= player.animation.interval then
        player.animation.timer = player.animation.timer - player.animation.interval
        player.animation.frame_id = player.animation.frame_id + 1
        if player.animation.frame_id > player.animation[player.current_state].total then
            player.animation.frame_id = 1
        end
        player.animation.current = player.animation[player.current_state].frames[player.animation.frame_id]
    end
end

function player.move(dt)
    local keydown = love.keyboard.isDown
    if keydown("right", "d") then
        player.vx = math.min(player.vx + player.acceleration * dt, player.max_speed)
        player.scale_x = -1
    elseif keydown("left", "a") then
        player.vx = math.max(player.vx - player.acceleration * dt, -player.max_speed)
        player.scale_x = 1
    else
        if player.vx > 0 then
            player.vx = math.max(0, player.vx - player.friction * dt)
        elseif player.vx < 0 then
            player.vx = math.min(0, player.vx + player.friction * dt)
        end
    end

    player.on_ground = player.check_ground()

    if player.on_ground and player.vy >= 0 then
        player.jumps_left = player.maximum_jumps
    end

    -- Check ceiling ground
    local _, box2d_yVelocity = player.physics.body:getLinearVelocity()
    if player.vy == player.last_yVelocity and player.vy < 0 and box2d_yVelocity > player.vy + 1 then
        player.vy = box2d_yVelocity
    end

    if not player.on_ground then
        player.vy = player.vy + player.gravity * dt
    elseif player.vy > 0 then
        player.vy = 0
    end

    player.physics.body:setLinearVelocity(player.vx, player.vy)
    player.last_yVelocity = player.vy

    -- Sync physics
    player.x, player.y = player.physics.body:getPosition()
    player.rotation = player.physics.body:getAngle()
end

function player.check_falling()
    -- Check falling
    if player.y > 2500 then
        player.toggle_spawn = true
    end
end

function player.check_ground()
    local mine = player.physics.fixture
    for _, c in ipairs(player.physics.body:getContacts()) do
        if c:isTouching() then
            local a, b = c:getFixtures()
            local nx, ny = c:getNormal()
            if a ~= mine then
                ny = -ny
            end

            if ny > 0.5 then
                return true
            end
        end
    end

    return false
end

player.jump = function()
    if player.jumps_left > 0 then
        player.vy = -player.jump_amount
        player.jumps_left = player.jumps_left - 1
    end
end

function player.spawn()
    -- Reset the variables
    player.x = player.spawn_X
    player.y = player.spawn_Y
    player.scale_x = 1
    player.scale_y = 1

    player.vx, player.vy = 0, 0

    player.physics.body:setPosition(player.x, player.y)
    player.physics.body:setLinearVelocity(player.vx, player.vy)

    player.current_state = "idle"

    player.on_ground = false
    player.maximum_jumps = player.set_multiple_jump
    player.jumps_left = 0
    player.last_yVelocity = 0

    player.toggle_spawn = false

    -- IMPORTANT
    player.physics.body:setAwake(true)
end

function player.draw_player_hitbox()
    if settings.debug_mode then
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.polygon("line", player.physics.body:getWorldPoints(player.physics.shape:getPoints()))
        love.graphics.setColor(1, 1, 1, 1)
    end
end

function player.begin_contact(a, b, contact) end

function player.end_contact(a, b, contact) end

return player
