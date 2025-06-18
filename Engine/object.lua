---@class Object
Object = {}
Object.__index = Object

function Object:new(_)
end
function Object:update(dt)
end
function Object:draw()
end

-- OOP 
function Object:extend()
    -- sets the new class
    local class = {}
    -- add the properties from the original class
    for k, v in pairs(self) do
        if k:find("__") == 1 then
            class[k] = v
            print(v)
        end
    end
    class.__index = class
    setmetatable(class, self)
    return class
end
-- Checks if the current object is from T class
function Object:is(T)
    local mt = getmetatable(self)
    while mt do
        if mt == T then
            return true
        end
      mt = getmetatable(mt)
    end
    return false
end

--[[The __call metamethod is a special function in Lua that gets\
    triggered when an object is called as if it were a function.]]
function Object:__call(...)
    local obj = setmetatable({}, self)
    obj:new(...)
    return obj
end