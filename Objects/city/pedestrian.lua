---@class Pedestrian:Entity
Pedestrian = Entity:extend()

function Pedestrian:new(x, y, direction)
    Entity.new(self, x, y)

    self:setupAnimation(love.graphics.newImage("Assets/City/crosswalk_people.png"), 2, 1)
    self:addAnimation("IDLE", {1, 2}, 12, true)
    self.animation:play("IDLE")

    self:setPivot(8, 24)
    self:setHitbox(-8, -4, 16, 4)
    self.collisionOn = true

    self.leaving = false
    self.leaveDir = direction -- -1 or 1
    self.destination = (self.leaveDir == -1 and -30 or 222)
    self.deltaMult = math.random() * (2.5 - 1.2) + 1.2
    self.killTimer = 0
end

function Pedestrian:update(dt)
    Entity.update(self, dt)
    if self.leaving then
        self.x = Utils.lerp(self.x, self.destination, dt * self.deltaMult)
        self.killTimer = self.killTimer + dt
        if self.killTimer >= 3.0 then
            self:destroy(CurrentStage.objects)
        end
    end
end

function Pedestrian:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y+1, 7, 2)
    Entity.draw(self)
end

function Pedestrian:outOfTheWay()
    self.leaving = true
end