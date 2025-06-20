---@class Points: Entity
Points = Entity:extend()

function Points:new(x, y)
    Entity.new(self, x, y)
    self:setPivot(8, 8)
    self:setHitbox(-4, -4, 8, 8)
    self:setSprite("Assets/math.png")
    self:setScale(2, 2)
    self.collisionLayer = "item"
    self.collisionMask = {"player"}

    self:setupAnimation(love.graphics.newImage("Assets/math.png"), 3, 2)
    self:addAnimation("PLUS", {1, 2, 3, 2}, 16, true)
    self:addAnimation("MINUS", {4, 5, 6, 5}, 16, true)
    self.animation:play("MINUS")
end