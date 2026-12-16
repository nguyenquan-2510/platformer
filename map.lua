local STI = require("libs.sti")
local Map = {}
Map.__index = Map

function Map.new(map_file, world)
    local self = setmetatable({}, Map)
    self.sti = STI(map_file or "maps/lua/map1.lua", { "box2d" })
    -- Hide the fill rectangle, only show the hitboxes
    self.sti.layers.solid.visible = false
    self.has_world = world ~= nil
    if self.has_world then
        self.sti:box2d_init(world)
    end
    return self
end

function Map:update(dt)
    self.sti:update(dt)
end

function Map:draw()
    self.sti:draw()
    if self.has_world then
        love.graphics.setColor(1, 0, 0, 1)
        self.sti:box2d_draw()
        love.graphics.setColor(1, 1, 1, 1)
    end
end

return Map
