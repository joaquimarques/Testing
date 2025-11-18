---@class Bullet: Entity
Bullet = Entity:extend()

function Bullet:new(x, y)
  Entity.new(self, x, y)
  self:setSprite("Assets/normal_bullet.png")
  self:setHitbox(-4, -4, 8, 8)
  self:setPivot(8, 8)
  self:setScale(1, 1)
  self.collisionLayer = "projectile"
  self.collisionMask = {"enemy"}

  self:setupAnimation(love.graphics.newImage("Assets/cross.png"), 3, 1)
  self:addAnimation("CROSS", {1, 2, 3, 2}, 6, true)
  self.animation:play("CROSS")

  self.speed = 200
  self.velocity.y = -self.speed
end
function Bullet:update(dt)
  Entity.update(self, dt)
  self.velocity.y = -self.speed*dt
  self:applyVelocity()

  if self.y < -192 then
    self:destroy(Objects)
  end
end
function Bullet:onCollision(other)
  self:destroy(Objects)
  other.hp = other.hp - 1
end

function Bullet:draw()
  Entity.draw(self)
  -- not "Sprite:draw()". we need to pass the bullet's self
  --self:drawSelf()
end