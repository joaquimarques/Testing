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
    
    self.speed = 125
    self.canShoot = true
    self.shootDelay = 0.15
    self.animTime = 0
    simpleAnim(self)
    self.hp = 20
end

function Player:update(dt)
    Entity.update(self, dt)

    self.velocity = Input.getVector("LEFT", "RIGHT", "UP", "DOWN", true) * self.speed * dt
    self:applyVelocity()

    if self.velocity ~= Vector(0, 0) then
        self.animTime = self.animTime + dt
        simpleAnim(self)
    else
        self.scaleX = Utils.lerp(self.scaleX, 1, dt*15)
        self.scaleY = Utils.lerp(self.scaleY, 1, dt*15)
    end

    if Input.justPressed("SHOOT") and self.canShoot then
        self.canShoot = false
        AddObject(Objects, Bullet(self.x, self.y-8))
    end
    if not self.canShoot then
        self.shootDelay = self.shootDelay - dt
        if self.shootDelay <= 0 then
            self.canShoot = true
            self.shootDelay = 0.15
        end
    end
    
end

function Player:damage(amount)
    self.hp = self.hp - amount
    if self.hp <= 0 then
        self:destroy(Objects)
    end
end

function Player:draw()
    --love.graphics.ellipse("fill", self.x, self.y+60, 75, 15)
    Entity.draw(self)
    --love.graphics.print(tostring(self.appliedVelocity), self.x-64, self.y)
end