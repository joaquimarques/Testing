---@class Entity: Sprite
Entity = Sprite:extend()

function Entity:new(x, y)
    Sprite.new(self, x, y)
    
    Entity:setHitbox(0, 0, 16, 16)
    self.hitboxActive = true
    self.collisionLayer = "" -- What you are. "player", "enemy", "projectile".
    self.collisionMask = {} -- What you are gonna collide with.
    self.velocity = Vector(0, 0)
    self.group = ""
    self.can_move = true
end

function Entity:setHitbox(x, y, w, h)
    self.hitboxX, self.hitboxY = x, y
    self.hitboxW, self.hitboxH = w, h
end

function Entity:onCollision(other)
end

function Entity:isFromGroup(group)
    return self.group == group
end

function Entity:update(dt)
    Sprite.update(self, dt)
    if self.can_move then
       self.x = self.x + self.velocity.x * dt
        self.y = self.y + self.velocity.y * dt 
    end
end

function Entity:draw()
    Sprite.draw(self)
    if DebugCollisions then
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.rectangle("line", self.x+self.hitboxX, self.y+self.hitboxY, self.hitboxW, self.hitboxH)
        love.graphics.setColor(1, 1, 1)
    end
end