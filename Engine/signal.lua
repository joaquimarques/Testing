local Signal = {}
Signal.__index = function(self, key)
	return Signal[key] or (function()
		local t = {}
		rawset(self, key, t)
		return t
	end)()
end
-- Signals -> {name = func, name=func}

function Signal:emit(name, ...)
    for f in pairs(self[name]) do
        --f(...)
    end
end

function Signal:connect(name, func)
    self[name][func] = func
    print(self[name][func])
    return func
end

function Signal.new()
	return setmetatable({}, Signal)
end

local default = Signal.new()

local module = {}
for k in pairs(Signal) do
	if k ~= "__index" then
		module[k] = function(...) return default[k](default, ...) end
	end
end

return setmetatable(module, {__call = Signal.new})
