---@class Vector: Object
Vector = Object:extend()

function Vector:new(x, y)
    self.x, self.y = x, y
end

function Vector:print()
    print("(x: "..self.x..", y: "..self.y..")")
end

function Vector:len()
    return math.sqrt(self.x*self.x + self.y*self.y)
end

function Vector:normalized()
    local v = Vector(self.x, self.y)
    local l = self:len()
    if l > 1 then
        v.x = v.x / l
        v.y = v.y / l
    end
    return v
end

function Vector:angle()
    return math.atan2(self.y, self.x)
end

function Vector:__call(...)
    local v = setmetatable({}, self)
    v:new(...)
    return v
end