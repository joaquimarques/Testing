---@class SockAndBuskin: Entity
SockAndBuskin = Entity:extend()

function SockAndBuskin:new(x, y)
    Entity.new(self, x, y)
    self:setSprite("Assets/sock_and_buskin.png")
    self:setHitbox(-8, -8, 16, 16)
    self:setScale(1, 1)
    self:setPivot(8, 8)
    self.collisionLayer = "enemy"
    self.collisionMask = {"player"}
    
    self.playerReference = PlayerRef
    self.acceleration = 2
    self.maxVel = 155
    self.dir = Vector(0, 0)
    self.current_mask = math.random(0, 1)
    self.hp = 10

    self:setupAnimation(love.graphics.newImage("Assets/sock_and_buskin.png"), 2, 1)
    self:addAnimation("SOCK", {1}, 1, false)
    self:addAnimation("BUSKIN", {2}, 1, false)
    self.sprs = {["0"]="BUSKIN", ["1"]="SOCK"}
    self.animation:play(self.sprs[tostring(self.current_mask)])
end
function SockAndBuskin:update(dt)
    Entity.update(self, dt)

    if self.playerReference then
        --self.dir = Vector(self.playerReference.x - self.x, self.playerReference.y - self.y)
        self.dir = Vector(self.playerReference.x, self.playerReference.y-16) - Vector(self.x, self.y)
        self.dir = self.dir:normalized()
        self.velocity = self.velocity:moveToward(self.dir * self.maxVel, self.acceleration)
        self.rotation = Utils.lerpAngle(self.rotation, Utils.degToRad((self.velocity.x/155)*20), dt*4)
    end

    if self.hp <= 0 then
        self:destroy(Objects)
    end

    if PlaceMeeting(self.x+self.hitboxX+self.appliedVelocity.x, self.y+self.hitboxY+self.appliedVelocity.y, self.hitboxW, self.hitboxH, self.playerReference) then
        --print("Place Meeting!")

        self.velocity = Vector(0, 0)
    end

    self:applyVelocity(dt)
end

function SockAndBuskin:onCollision(other)
end

function SockAndBuskin:switch(maskNum)
    self.current_mask = maskNum
    self.animation:play(self.sprs[tostring(self.current_mask)])
end