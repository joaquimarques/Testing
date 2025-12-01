Stage = Object:extend()

function Stage:new()
    Object.new(self)
    self.objects = {}
    self.paused = false
    self.name = ""
    self.sectors = {}
    self:load()
end

function Stage:load()
end
function Stage:update(dt)
end
function Stage:draw()
end
