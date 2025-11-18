---@class Chest: Entity
Chest = Entity:extend()

function Chest:new(x, y, inside, score)
    Entity.new(self, x, y);
    self:setSprite("Assets/chest_sheet.png")
    self:setScale(1, 1)
    self:setHitbox(-5, -7, 10, 7)
    self:setPivot(8, 14)
    self.collisionOn = true

    self:setupAnimation(love.graphics.newImage("Assets/chest_sheet.png"), 4, 1)
    self:addAnimation("CHEST", {1}, 10, false)
    self:addAnimation("OPEN", {1, 2, 3, 4}, 10, false)
    self.animation:play("CHEST")

    self.objectInside = inside or nil
    self.score = score or 100
end

function Chest:open()
    if self.objectInside then
        local obj = self.objectInside(self.x, self.y+16)
        AddObject(Objects, obj)
        self.animation:play("OPEN")
    end
    Score = Score + self.score
end