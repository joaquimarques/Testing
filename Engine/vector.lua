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

function Vector.__add(a, b)
    assert(a:is(Vector) and b:is(Vector), "Must be vectors.")
    return Vector(a.x + b.x, a.y + b.y)
end

function Vector.__sub(a, b)
    assert(a:is(Vector) and b:is(Vector), "Must be vectors.")
    return Vector(a.x - b.x, a.y - b.y)
end

function Vector.__mul(a, b)
    if type(a) == "number" then
        return Vector(b.x * a, b.y * a)
    elseif type(b) == "number" then
        return Vector(a.x * b, a.y * b)
    else
        return Vector(a.x * b.x, a.y * b.y)
    end
end

function Vector.__div(a, b)
    return Vector(a.x / b, a.y / b)
end

function Vector.__eq(a, b)
    return a.x == b.x and a.y == b.y
end

function Vector:__call(...)
    local v = setmetatable({}, self)
    v:new(...)
    return v
end