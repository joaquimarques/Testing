---@class Pedestrian:Entity
Pedestrian = Entity:extend()

function Pedestrian:new(x, y, direction)
    Entity.new(self, x, y)

    self:setupAnimation("Assets/City/crosswalk_people.png", 2, 1)
    self:addAnimation("IDLE", {1, 2}, 12, true)
    self.animation:play("IDLE")

    self:setPivot(8, 24)
    self:setHitbox(-8, -4, 16, 4)
    self.collisionOn = true

    self.extraParent = nil
    self.leaving = false
    self.leaveDir = direction -- -1 or 1
    self.destination = (self.leaveDir == -1 and -30 or 222)
    self.deltaMult = math.random() * (2.5 - 1.2) + 1.2
    self.killTimer = 0
    self.hp = 12
    self.squashed = false
    self.splat = love.audio.newSource("Assets/City/splat.ogg", "static")
    self.splat:setVolume(0.48)
end

function Pedestrian:update(dt)
    Entity.update(self, dt)
    if self.leaving then
        self.x = Utils.lerp(self.x, self.destination, dt * self.deltaMult)
        self.killTimer = self.killTimer + dt
        if self.killTimer >= 3.0 then
            self:kill(CurrentStage.objects, self.extraParent)
        end
    else
        IsOverlappingClass(self, Bullet, function (en)
            en:destroy(CurrentStage.objects)
            self.hp = self.hp - 1
            if self.hp <= 0 then
                --self:destroy(CurrentStage.objects)
                self:kill(CurrentStage.objects, self.extraParent)
            end
        end)
    end
end

function Pedestrian:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    if self.squashed then
        love.graphics.ellipse("fill", self.x, self.y+1, 12, 2)
    else
        love.graphics.ellipse("fill", self.x, self.y+1, 7, 2)
    end
    Entity.draw(self)
end

function Pedestrian:outOfTheWay()
    self.leaving = true
end

function Pedestrian:kill(objTable, extraTable)
    for k, v in pairs(extraTable) do
        if v == self then
            table.remove(extraTable, k)
        end
    end
    self:destroy(objTable)
end

function Pedestrian:squash()
    self.squashed = true
    self.splat:play()
    self:setScale(2, 0.2)
    self.collisionOn = false
end