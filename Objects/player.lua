---@class Player: Entity
Player = Entity:extend()

function Player:new(x, y)
    Entity.new(self, x, y)
    self:setHitbox(-6, -6, 12, 6)
    self:setSprite(Assets.PLAYER)
    self:setPivot(8, 32)
    self.collisionLayer = "player"
    self.collisionMask = {"wall"}
    
    self.hp = 20
    self.maxSpeed = 120
    self.acceleration = 8
    self.friction = 10
    self.canShoot = true
    self.shootDelay = 0.01
    self.animTime = 0
    self.preVelocity = Vector(0, 0)
    self.canWalk = true

    -- Car runover
    self.squashed = false
    self.squashTimer = 0.0
    self.splatSfx = love.audio.newSource("Assets/City/splat.ogg", "static")
    self.splatSfx:setVolume(0.48)
    self.reverseSplatSfx = love.audio.newSource("Assets/City/splat_reverse.ogg", "static")
    self.reverseSplatSfx:setVolume(0.48)

    PlayerRef = self
end

function Player:update(dt)
    Entity.update(self, dt)

    
    local v = Input.getVector("LEFT", "RIGHT", "UP", "DOWN", true)
    if v ~= Vector(0, 0) then
        self.preVelocity = Utils.lerp(self.preVelocity, v*self.maxSpeed, self.acceleration*dt)
    else
        self.preVelocity = Utils.lerp(self.preVelocity, Vector(0, 0), self.friction*dt)
    end

    self.velocity = self.preVelocity * dt
    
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
    if self.canWalk then
        self.x = self.x + self.velocity.x
        self.y = self.y + self.velocity.y
    end
    --self:applyVelocity(dt)
    if self.canWalk then
        if self.velocity.x < 0.1 and self.velocity.x > -0.1 and self.velocity.y < 0.1 and self.velocity.y > -0.1 then
            self.scaleX = Utils.lerp(self.scaleX, 1, dt*10)
            self.scaleY = Utils.lerp(self.scaleY, 1, dt*10)
        else
            self.animTime = self.animTime + dt
            self.scaleY = 1 + math.sin(self.animTime*10) * 0.22
            self.scaleX = 1 - math.sin(self.animTime*10) * 0.22
        end
        self.rotation = Utils.degToRad((self.preVelocity.x / (self.maxSpeed)) * 10)
    end

    if self.squashed then
        self.squashTimer = self.squashTimer + dt
        if self.squashTimer >= 3 then
            self.squashed = false
            self.canWalk = true
            self.reverseSplatSfx:play()
        end
    end


    if Input.justPressed("SHOOT") and self.canShoot then
        self.canShoot = false
        AddObject(CurrentStage.objects, Bullet(self.x, self.y-10))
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
        self:destroy(CurrentStage.objects)
    end
end

function Player:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y, 7, 2)
    Entity.draw(self)
    --love.graphics.print(tostring(self.appliedVelocity), self.x-64, self.y)
end

function Player:squash()
    self.splatSfx:play()
    self.squashed = true
    self.squashTimer = 0
    self.canWalk = false
    self:setScale(2, 0.2)
end