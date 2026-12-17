local STI = require("libs.sti")
local Map = {}
Map.__index = Map

function Map.new(map_file, world)
    local self = setmetatable({}, Map)
    self.sti = STI(map_file or "maps/lua/map1.lua", { "box2d" })

    -- Some essential settings
    local collision_layer = self.sti.layers.solid
    local object_layer = self.sti.layers.obj

    collision_layer.visible = false
    object_layer.visible = false

    self.sti:box2d_init(world)
    return self
end

function Map:update(dt)
    self.sti:update(dt)
end

function Map:draw()
    self.sti:draw()
end

function Map:draw_map_collision()
    love.graphics.setColor(1, 0, 0, 1)
    self.sti:box2d_draw()
    love.graphics.setColor(1, 1, 1, 1)
end

return Map
