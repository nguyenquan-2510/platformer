local settings = require("settings")

local trampoline = {}

local trampolines_generated = {}

function trampoline.new(x, y, width, height, world)
    local self = setmetatable({}, trampoline)

    -- Remember the width and height size is not the actual size of the trampoline hitbox
    -- Those are the width and height of the shape that represents the trampoline in the map

    self.x = x + width / 2
    self.y = y + height * 3 / 4
    self.width = width
    self.height = height

    self.physics = {}

    self.physics.hitbox = { width = width / 2, height = height / 2 }
    self.physics.body = love.physics.newBody(world, self.x, self.y, "static")
    self.physics.shape = love.physics.newRectangleShape(self.physics.hitbox.width, self.physics.hitbox.height)
    self.physics.fixture = love.physics.newFixture(self.physics.body, self.physics.shape)

    table.insert(trampolines_generated, self)
end

function trampoline:update(dt) end

function trampoline:draw()
    if settings.debug_mode then
        love.graphics.setColor(settings.obj_hitbox_color or { 0, 1, 0, 1 })
        love.graphics.polygon("line", self.physics.body:getWorldPoints(self.physics.shape:getPoints()))
        love.graphics.setColor(1, 1, 1, 1)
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

return trampoline
