---@class Player: Entity
Player = Entity:extend()

function Player:new(x, y)
    Entity.new(self, x, y)
    self:setHitbox(-64, -64, 128, 128)
    self:setSprite("Assets/player128x128.png")
    self:setPivot(64, 64)
    self.collisionLayer = "player"
    self.collisionMask = {"wall"}
    
    self.speed = 255
end

function Player:update(dt)
    Entity.update(self, dt)

    self.velocity = Vector(0, 0)
    if KeyPressed("d") then
        self.velocity.x = self.speed
    end
    if KeyPressed("a") then
        self.velocity.x = -self.speed
    end
    if KeyPressed("s") then
        self.velocity.y = self.speed
    end
    if KeyPressed("w") then
        self.velocity.y = -self.speed
    end
    self:applyVelocity(dt)
end

function Player:draw()
    love.graphics.ellipse("fill", self.x, self.y+60, 75, 15)
    Entity.draw(self)
end