---@class Bullet: Entity
Bullet = Entity:extend()

function Bullet:new(x, y)
  Entity.new(self, x, y)
  self:setSprite("Assets/cross.png")
  self:setHitbox(-4, -4, 8, 8)
  self:setPivot(8, 8)
  self:setScale(1, 1)
  self.collisionLayer = "projectile"
  self.collisionMask = {"enemy"}

  self.speed = 200
  self.velocity.y = -self.speed
end
function Bullet:update(dt)
  Entity.update(self, dt)
  self.velocity.y = -self.speed
  self:applyVelocity(dt)

  if self.y < -192 then
    self:destroy(CurrentStage.objects)
  end
end
function Bullet:onCollision(other)
  self:destroy(CurrentStage.objects)
  other.hp = other.hp - 1
end

function Bullet:draw()
  love.graphics.setColor(0, 0, 0, 0.55)
  love.graphics.ellipse("fill", self.x, self.y+5, 3, 2)
  Entity.draw(self)
  -- not "Sprite:draw()". we need to pass the bullet's self
  --self:drawSelf()
end