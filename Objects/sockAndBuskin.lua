---@class SockAndBuskin: Entity
SockAndBuskin = Entity:extend()

function SockAndBuskin:new(x, y, playerRef)
    Entity.new(self, x, y)
    self:setSprite("Assets/sock_and_buskin.png")
    self:setHitbox(-32, -32, 64, 64)
    self.collisionLayer = "enemy"
    self.collisionMask = {"player"}
    
    self.playerReference = playerRef
    self.speed = 65
    self.goto = Vector(0, 0)
    self.current_mask = math.random(0, 1)
    self.hp = 6

    self:setScale(4, 4)
    self:setPivot(8, 8)
    self:setupAnimation(love.graphics.newImage("Assets/sock_and_buskin.png"), 2, 1)
    self:addAnimation("SOCK", {1}, 1, false)
    self:addAnimation("BUSKIN", {2}, 1, false)
    local sprs = {["0"]="BUSKIN", ["1"]="SOCK"}
    self.animation:play(sprs[tostring(self.current_mask)])
end
function SockAndBuskin:update(dt)
    Entity.update(self, dt)
    if self.playerReference then
        self.goto = Vector(self.playerReference.x - self.x, self.playerReference.y - self.y)
        self.goto = self.goto:normalized()
        self.velocity.x, self.velocity.y = self.goto.x*self.speed, self.goto.y*self.speed
        --self.goto:print()
        self:applyVelocity(dt)
    end
    if self.hp <= 0 then
        self:destroy(Objects)
    end
end

function SockAndBuskin:switch()
    self.current_mask = math.random(0, 1)
    local sprs = {["0"]="BUSKIN", ["1"]="SOCK"}
    self.animation:play(sprs[tostring(self.current_mask)])
end