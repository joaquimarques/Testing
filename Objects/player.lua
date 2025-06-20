---@class Player: Entity
Player = Entity:extend()

local function simpleAnim(self)
    self.scaleY = 1 + math.sin(self.animTime*10) * 0.25
    self.scaleX = 1 - math.sin(self.animTime*10) * 0.25
end

function Player:new(x, y)
    Entity.new(self, x, y)
    self:setHitbox(-8, -12, 16, 12)
    self:setSprite("Assets/player.png")
    self:setPivot(8, 32)
    --self:setScale(2, 2)
    self.collisionLayer = "player"
    self.collisionMask = {"wall"}
    
    self.speed = 100
    self.animTime = 0
    simpleAnim(self)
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

    if self.velocity ~= Vector(0, 0) then
        self.animTime = self.animTime + dt
        simpleAnim(self)
    else
        self.scaleX = Utils.lerp(self.scaleX, 1, dt*15)
        self.scaleY = Utils.lerp(self.scaleY, 1, dt*15)
    end
end

function Player:draw()
    --love.graphics.ellipse("fill", self.x, self.y+60, 75, 15)
    Entity.draw(self)
end