---@class Entity: Sprite
Entity = Sprite:extend()

function Entity:new(x, y)
    Sprite.new(self, x, y)
    
    Entity.setHitbox(self, 0, 0, 16, 16)
    self.hitboxActive = true
    self.collisionLayer = "" -- What you are. "player", "enemy", "projectile".
    self.collisionMask = {} -- What you are gonna collide with. {"wall", "ground", "enemy"}
    self.velocity = Vector(0, 0)
    self.group = ""
    self.collisionOn = true -- Static collision

    self.appliedVelocity = Vector(0, 0)
end

function Entity:setHitbox(x, y, w, h)
    self.hitboxX, self.hitboxY = x, y
    self.hitboxW, self.hitboxH = w, h
end

function Entity:setVelocity(v)
    self.velocity = v
end

function Entity:onCollision(other)
end

function Entity:isFromGroup(group)
    return self.group == group
end

function Entity:update(dt)
    Sprite.update(self, dt)
end

function Entity:applyVelocity()
    self.x = self.x + self.velocity.x
    self.y = self.y + self.velocity.y
end

function Entity:draw()
    Sprite.draw(self)
    if DebugCollisions then
        love.graphics.setColor(1, 0, 0, 0.6)
        love.graphics.rectangle("fill", self.x+self.hitboxX, self.y+self.hitboxY, self.hitboxW, self.hitboxH)
        love.graphics.setColor(1, 1, 1)
    end
end