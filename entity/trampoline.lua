local settings = require("settings")
local player = require("entity.player")

local trampoline = {}
trampoline.__index = trampoline

local trampolines_generated = {}

trampoline.frames = {
    love.graphics.newImage("assets/trampoline/idle.png"),
    love.graphics.newImage("assets/trampoline/trigger.png"),
}

function trampoline.new(x, y, width, height, world)
    local self = setmetatable({}, trampoline)

    -- Remember the width and height size is not the actual size of the trampoline hitbox
    -- Those are the width and height of the shape that represents the trampoline in the map

    self.x = x + width / 2
    self.y = y + height / 2
    self.width = width
    self.height = height

    self.physics = {}

    self.physics.hitbox = { width = width / 2, height = height / 2 }
    self.physics.body = love.physics.newBody(world, self.x, self.y + self.height / 4, "static")
    self.physics.shape = love.physics.newRectangleShape(self.physics.hitbox.width, self.physics.hitbox.height)
    self.physics.fixture = love.physics.newFixture(self.physics.body, self.physics.shape)

    self.animation = {}
    self.animation.total = 2
    self.animation.frames = trampoline.frames

    self.animation.width, self.animation.height = self.animation.frames[1]:getDimensions()

    self.animation.current_frame_id = 1
    self.animation.current_frame = self.animation.frames[self.animation.current_frame_id]

    self.timer = 0
    self.trigger_time = settings.trampoline.trigger_time or 0.75

    table.insert(trampolines_generated, self)
end

function trampoline:set_frame(frame_id)
    self.animation.current_frame_id = frame_id
    self.animation.current_frame = self.animation.frames[self.animation.current_frame_id]
end

function trampoline:update(dt)
    if self.timer > 0 then
        self.timer = self.timer - dt
        self:set_frame(2)
    else
        self.timer = 0
        self:set_frame(1)
    end
end

function trampoline:draw()
    love.graphics.draw(
        self.animation.current_frame,
        self.x,
        self.y,
        0,
        1,
        1,
        self.animation.width / 2,
        self.animation.height / 2
    )
    if settings.debug_mode then
        love.graphics.setColor(settings.obj_hitbox_color or { 0, 1, 0, 1 })
        love.graphics.polygon("line", self.physics.body:getWorldPoints(self.physics.shape:getPoints()))
        love.graphics.setColor(1, 1, 1, 1)
    end
end

function trampoline:begin_contact(a, b, contact)
    if
        (a == self.physics.fixture and b == player.physics.fixture)
        or (b == self.physics.fixture and a == player.physics.fixture)
    then
        self.timer = self.trigger_time
        local bounce_amount = settings.trampoline.bounce_amount or player.jump_amount * 3

        player.vy = -bounce_amount
        player.jumps_left = 1
    end
end

function trampoline:end_contact(a, b, contact) end

function trampoline.all_begin_contact(a, b, contact)
    for _, select in ipairs(trampolines_generated) do
        select:begin_contact(a, b, contact)
    end
end

function trampoline.all_end_contact(a, b, contact)
    for _, select in ipairs(trampolines_generated) do
        select:end_contact(a, b, contact)
    end
end

function trampoline.update_all(dt)
    for _, select in ipairs(trampolines_generated) do
        select:update(dt)
    end
end

function trampoline.draw_all()
    for _, select in ipairs(trampolines_generated) do
        select:draw()
    end
end

function trampoline.clear()
    trampolines_generated = {}
end

return trampoline
