Stage = Object:extend()

function Stage:new()
    Object.new(self)
    self.objects = {}
    self.paused = false
end

function Stage:load()
end
function Stage:update(dt)
end
function Stage:draw()
end
