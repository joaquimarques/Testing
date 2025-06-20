---@class Bullet: Entity
Bullet = Entity:extend()

function Bullet:new(x, y)
  Entity.new(self, x, y)
  self:setSprite("Assets/normal_bullet.png")
  self:setHitbox(-8, -25, 18, 50)
  self:setPivot(12, 30)
  self.collisionLayer = "projectile"
  self.collisionMask = {"enemy"}

  self.speed = 655
  self.velocity.y = -self.speed
end
function Bullet:update(dt)
  Entity.update(self, dt)
  self:applyVelocity(dt)

  if self.y < -20 then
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