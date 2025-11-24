---@class SockAndBuskin: Entity
SockAndBuskin = Entity:extend()

function SockAndBuskin:new(x, y)
    Entity.new(self, x, y)
    self:setSprite("Assets/sock_and_buskin.png")
    self:setHitbox(-5, -8, 10, 8)
    self:setScale(1, 1)
    self:setPivot(8, 14)
    self:setOffset(0, -10)
    
    self.playerReference = PlayerRef
    self.acceleration = 20
    self.maxVel = 140
    self.dir = Vector(0, 0)
    self.current_mask = math.random(0, 1)
    self.hp = 7
    self.chaseMode = true

    self:setupAnimation(love.graphics.newImage("Assets/sock_and_buskin.png"), 2, 1)
    self:addAnimation("SOCK", {1}, 1, false)
    self:addAnimation("BUSKIN", {2}, 1, false)
    self.sprs = {["0"]="BUSKIN", ["1"]="SOCK"}
    self.animation:play(self.sprs[tostring(self.current_mask)])
end
function SockAndBuskin:update(dt)
    Entity.update(self, dt)

    if self.playerReference and self.chaseMode then
        self.dir = Vector(self.playerReference.x + math.random(-10, 10), self.playerReference.y + math.random(-10, 10)) - Vector(self.x, self.y)
        self.dir = self.dir:normalized()
        self.velocity = self.velocity:moveToward(self.dir * self.maxVel, self.acceleration * 7 *dt)
        self.rotation = Utils.lerpAngle(self.rotation, Utils.degToRad((self.velocity.x/(self.maxVel))*20), self.acceleration*dt)
    else
        self.velocity = self.velocity:moveToward(Vector(0, 0), dt*2)
        self.rotation = Utils.lerpAngle(self.rotation, 0, dt)
    end

    IsOverlappingClass(self, Bullet, function (en)
        en:destroy(CurrentStage.objects)
        self.hp = self.hp - 1
    end)

    if self.hp <= 0 then
        self:destroy(CurrentStage.objects)
    end

    self.x = self.x + self.velocity.x * dt
    self.y = self.y + self.velocity.y * dt
end

function SockAndBuskin:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y, 5, 2)
    Entity.draw(self)
end

function SockAndBuskin:switch(maskNum)
    self.current_mask = maskNum
    self.animation:play(self.sprs[tostring(self.current_mask)])
end