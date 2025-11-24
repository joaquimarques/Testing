---@class Points: Entity
Points = Entity:extend()

function Points:new(x, y, amount)
    Entity.new(self, x, y)
    self:setPivot(8, 8)
    self:setHitbox(-4, -4, 8, 8)
    self:setSprite("Assets/math.png")
    self:setScale(1, 1)
    self.collisionLayer = "item"
    self.collisionMask = {"player"}
    self:setupAnimation(love.graphics.newImage("Assets/math.png"), 3, 2)
    self:addAnimation("PLUS", {1, 2, 3, 2}, 4, true)
    self:addAnimation("MINUS", {4, 5, 6, 5}, 4, true)

    local a = {[1] = 100, [2] = -100}
    self.points = amount or a[math.random(1, 2)]
    if self.points > 0 then
        self.animation:play("PLUS")
    elseif self.points < 0 then
        self.animation:play("MINUS")
    end
end

function Points:update(dt)
    Entity.update(self, dt)
    IsOverlappingClass(self, Player, function ()
        Score = Score + self.points
        self:destroy(CurrentStage.objects)
    end)
end

function Points:onCollision(other) 
end