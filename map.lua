local STI = require "libs.sti"
local Map = {}
Map.__index = Map

function Map.new(map_file, world)
    local self = setmetatable({}, Map)
    self.sti = STI(map_file or "maps/lua/map1.lua", {"box2d"})
    if world then
        self.sti:box2d_init(world)
    else self.has_world = false
    end
    return self
end

function Map:update(dt)
    self.sti:update(dt)
end

function Map:draw()
    self.sti:draw()
    if not self.has_world then
        love.graphics.setColor(1, 0, 0, 1)
        self.sti:box2d_draw()
        love.graphics.setColor(1, 1, 1, 1)
    end
end

return Map