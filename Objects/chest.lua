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
    self.opened = false
end

function Chest:update(dt)
    Entity.update(self, dt)
    if Input.justPressed('INTERACT') and self.opened == false then
        if CheckRectangleCollision(self.x-12, self.y-12, 24, 18, PlayerRef.x-1, PlayerRef.y-1, 2, 2) then
            self.opened = true
            self:open()
        end
    end
end

function Chest:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y, 7, 2)
    Entity.draw(self)
end

function Chest:open()
    if self.objectInside then
        self.animation:play("OPEN")
        local obj = self.objectInside(self.x, self.y+8)
        AddObject(CurrentStage.objects, obj)
    end
    Score = Score + self.score
end