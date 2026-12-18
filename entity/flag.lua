local settings = require("settings")
local player = require("entity.player")

local Flag = {}
Flag.__index = Flag

Flag.touched = false

local flags_spawned = {}

function Flag.new(x, y, width, height, world)
    local this = setmetatable({}, Flag)
    this.x, this.y = x, y
    this.width = width
    this.height = height

    this.physics = {}
    this.physics.body = love.physics.newBody(world, this.x + this.width / 2, this.y + this.height / 2, "static")
    this.physics.shape = love.physics.newRectangleShape(this.width, this.height)
    this.physics.fixture = love.physics.newFixture(this.physics.body, this.physics.shape)
    this.physics.fixture:setSensor(true)

    table.insert(flags_spawned, this)
end

function Flag:reset()
    Flag.touched = false
end

function Flag.reset_all_flags()
    for _, select in ipairs(flags_spawned) do
        select:reset()
    end
end

function Flag:draw()
    if settings.debug_mode then
        love.graphics.setColor(0, 1, 0, 1)
        love.graphics.polygon("line", self.physics.body:getWorldPoints(self.physics.shape:getPoints()))
        love.graphics.setColor(1, 1, 1, 1)
    end
end

function Flag.draw_all_flags()
    for _, selected in ipairs(flags_spawned) do
        selected:draw()
    end
end

function Flag.clear()
    flags_spawned = {}
end

function Flag.all_begin_contact(a, b, contact)
    for _, selected in ipairs(flags_spawned) do
        selected:begin_contact(a, b, contact)
    end
end

function Flag:begin_contact(a, b, contact)
    local touched = false
    if a == self.physics.fixture and b == player.physics.fixture then
        touched = true
    elseif b == self.physics.fixture and a == player.physics.fixture then
        touched = true
    end
    Flag.touched = touched
end

return Flag
