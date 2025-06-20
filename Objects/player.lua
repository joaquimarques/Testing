---@class Player: Entity
Player = Entity:extend()

function Player:new(x, y)
    Entity.new(self, x, y)
    self:setHitbox(-8, -8, 16, 8)
    self:setSprite("Assets/player.png")
    self:setPivot(8, 32)
    self:setScale(2, 2)
    self.collisionLayer = "player"
    self.collisionMask = {"wall"}
    
    self.speed = 135
end

function Player:update(dt)
    Entity.update(self, dt)

    self.velocity = Vector(0, 0)
    if KeyPressed("d") and not KeyPressed("a") then
        self.velocity.x = 1
    end
    if KeyPressed("a") and not KeyPressed("d") then
        self.velocity.x = -1
    end
    if KeyPressed("s") and not KeyPressed("w") then
        self.velocity.y = 1
    end
    if KeyPressed("w") and not KeyPressed("s") then
        self.velocity.y = -1
    end
    self.velocity = self.velocity:normalized() * self.speed
    self:applyVelocity(dt)
end

function Player:draw()
    --love.graphics.ellipse("fill", self.x, self.y+60, 75, 15)
    Entity.draw(self)
end