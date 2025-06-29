-- Based on mebens tutorial
-- https://ebens.me/posts/cameras-in-love2d-part-1-the-basics/

Camera = Object:extend()

function Camera:new(x, y, zoom)
    self.x, self.y = x or 0, y or 0
    self.zoom = zoom or Vector(1, 1)
    self.rotation = 0
end

function Camera:start()
    love.graphics.push()
    love.graphics.rotate(-self.rotation)
    love.graphics.scale(self.zoom.x, self.zoom.y)
    love.graphics.translate(-self.x, -self.y)
end

function Camera:finish()
    love.graphics.pop()
end

function Camera:move(x, y)
    self.x = self.x + x
    self.y = self.y + y
end

function Camera:rotate(rot)
    self.rotation = self.rotation + rot
end

function Camera:setPosition(x, y)
    self.x, self.y = x, y
end

function Camera:setZoom(v)
    self.zoom = v or Vector(1, 1)
end
