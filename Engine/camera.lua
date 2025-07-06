-- Based on mebens tutorial
-- https://ebens.me/posts/cameras-in-love2d-part-1-the-basics/

Camera = Object:extend()

function Camera:new(x, y, zoom)
    self.x, self.y = x or 0, y or 0
    if type(zoom) == "number" then
        self.zoom = Vector(zoom, zoom)
    else
        self.zoom = zoom or Vector(1, 1)
    end
    self.width, self.height = VIRTUAL_WITDH / self.zoom.x, VIRTUAL_HEIGHT / self.zoom.y
    self.rotation = 0
    self.layers = {}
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
    self:setPosition(self.x + x, self.y + y)
end

function Camera:follow(x, y, smooth, dt, speed)
    local targetX, targetY = x-self.width/2, y-self.height/2
    if smooth then
        targetX = Utils.lerp(self.x, x-self.width/2, dt*speed)
        targetY = Utils.lerp(self.y, y-self.height/2, dt*speed)
    end
    self:setPosition(targetX, targetY)
end

function Camera:rotate(rot)
    self.rotation = self.rotation + rot
end

function Camera:setPosition(x, y)
    self.x, self.y = x, y
end

function Camera:clamp(startX, startY, endX, endY)
    self.x = Utils.clamp(self.x, startX, endX-self.width)
    self.y = Utils.clamp(self.y, startY, endY-self.height)
    --print(self.x, self.y)
end

function Camera:setZoom(v)
    self.zoom = v or Vector(1, 1)
    self:recalibrate()
end

function Camera:mousePos()
    return Vector(love.mouse.getX()*self.zoom.x + self.x, love.mouse.getY()*self.zoom.y + self.y)    
end

function Camera:recalibrate()
    self.width, self.height = VIRTUAL_WITDH / self.zoom.x, VIRTUAL_HEIGHT / self.zoom.y
end
