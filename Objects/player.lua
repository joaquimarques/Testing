---@class Player: Entity
Player = Entity:extend()

function Player:new(x, y)
    Entity.new(self, x, y)
    self:setHitbox(-6, -6, 12, 6)
    self:setSprite("Assets/player.png")
    self:setPivot(8, 32)
    self.collisionLayer = "player"
    self.collisionMask = {"wall"}
    
    self.hp = 20
    self.maxSpeed = 125
    self.acceleration = 8
    self.friction = 10
    self.canShoot = true
    self.shootDelay = 0.01
    self.animTime = 0
end

function Player:update(dt)
    Entity.update(self, dt)

    local v = Input.getVector("LEFT", "RIGHT", "UP", "DOWN", true)*dt
    if v ~= Vector(0, 0) then
        self.velocity = Utils.lerp(self.velocity, v*self.maxSpeed, self.acceleration*dt)
    else
        self.velocity = Utils.lerp(self.velocity, Vector(0, 0), self.friction*dt)
    end
    --print(self.velocity)
    if IsCollidingAheadX(self, Entity) then
        while IsOverlappingValue(self.x+self.hitboxX+Utils.sign(self.velocity.x)*0.5, self.y+self.hitboxY, self.hitboxW, self.hitboxH, Entity) == false do
            self.x = self.x + Utils.sign(self.velocity.x)*0.5
        end
        self.velocity.x = 0
    end
    if IsCollidingAheadY(self, Entity) then
        while IsOverlappingValue(self.x+self.hitboxX, self.y+self.hitboxY+Utils.sign(self.velocity.y)*0.5, self.hitboxW, self.hitboxH, Entity) == false do
            self.y = self.y + Utils.sign(self.velocity.y)*0.5
        end
        self.velocity.y = 0
    end
    self:applyVelocity()

    print(self.velocity)
    if self.velocity.x < 0.1 and self.velocity.x > -0.1 and self.velocity.y < 0.1 and self.velocity.y > -0.1 then
        self.scaleX = Utils.lerp(self.scaleX, 1, dt*10)
        self.scaleY = Utils.lerp(self.scaleY, 1, dt*10)
    else
        self.animTime = self.animTime + dt
        self.scaleY = 1 + math.sin(self.animTime*10) * 0.22
        self.scaleX = 1 - math.sin(self.animTime*10) * 0.22
    end
    self.rotation = Utils.degToRad(10 * self.velocity.x)

    if Input.justPressed("SHOOT") and self.canShoot then
        self.canShoot = false
        AddObject(Objects, Bullet(self.x, self.y-16))
    end
    if not self.canShoot then
        self.shootDelay = self.shootDelay - dt
        if self.shootDelay <= 0 then
            self.canShoot = true
            self.shootDelay = 0.01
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