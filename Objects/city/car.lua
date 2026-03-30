---@class Car:Entity
Car = Entity:extend()

function Car:new(rightWay) --boolean
    Entity.new(self, rightWay and 128 or 32, rightWay and 224 or -32)
    self.rightWay = rightWay
    self.initialX, self.initialY = self.x, self.y
    self.velocity.y = rightWay and -65 or 65
    self.colors = {"GREEN", "RED", "PURPLE"}
    self.timer = 0
    self.honk = love.audio.newSource('Assets/City/car_horn.ogg', 'static')
    self.honk:setVolume(0.47)

    self:setPivot(16, 32)
    self:setHitbox(-13, -20, 26, 20)
    self:setupAnimation(Assets.CITY_CAR, 3, 2)
    self:addAnimation("GREEN FRONT", {1}, 12, false)
    self:addAnimation("GREEN BACK", {4}, 12, false)
    self:addAnimation("RED FRONT", {2}, 12, false)
    self:addAnimation("RED BACK", {5}, 12, false)
    self:addAnimation("PURPLE FRONT", {3}, 12, false)
    self:addAnimation("PURPLE BACK", {6}, 12, false)
    if self.rightWay then
        self.animation:play(self.colors[math.random(1, 3)].." BACK")
    else
        self.animation:play(self.colors[math.random(1, 3)].." FRONT")
    end
    self.honk:stop()
    self.honk:play()
end

function Car:update(dt)
    Entity.update(self, dt)
    self.timer = self.timer + dt
    self.velocity.x = math.cos(self.timer * 3) * 30
    self:applyVelocity(dt)

    IsOverlappingClasses(self, {Player, Pedestrian}, function (en)
        en:squash()
    end)

    if self.rightWay and self.y < self.initialY-256 then
        print("UPPED")
        self:destroy(CurrentStage.objects)
    elseif self.rightWay == false and self.y > self.initialY+256 then
        print("DOWNED")
        self:destroy(CurrentStage.objects)
    end
end

function Car:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y-4, 16, 8)
    Entity.draw(self)
end