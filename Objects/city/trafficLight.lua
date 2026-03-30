---@class TrafficLight:Entity
TrafficLight = Entity:extend()

function TrafficLight:new(x, y, hitsTilGreen, hitsTilYellow)
    Entity.new(self, x, y)

    --self:setSprite("Assets/City/traffic_light.png")
    self:setupAnimation(Assets.CITY_LIGHTS, 3, 1)
    self:addAnimation("RED", {1}, 12, false)
    self:addAnimation("YELLOW", {2}, 12, false)
    self:addAnimation("GREEN", {3}, 12, false)
    self.animation:play("RED")

    self:setOffset(0, -10)
    self:setPivot(5, 20)
    self:setHitbox(-4, -26, 8, 15)

    self.hits = 0
    self.tilYellow = hitsTilYellow or math.floor(hitsTilGreen/2)
    self.tilGreen = hitsTilGreen

    self.timer = 0
    self.hoverAnim = Sprite(self.x-8, self.y-16)
    self.hoverAnim:setupAnimation(love.graphics.newImage("Assets/City/floating_thing_effect.png"), 2, 1)
    self.hoverAnim:addAnimation("HOVERING", {1, 2}, 2, true)
    self.hoverAnim.animation:play("HOVERING")
end

function TrafficLight:update(dt)
    Entity.update(self, dt)
    self.hoverAnim:update(dt)

    self.timer = self.timer + dt
    self.offset.y = -10 + math.cos(self.timer * 2) * 2

    IsOverlappingClass(self, Bullet, function (en)
        en:destroy(CurrentStage.objects)
        self.hits = self.hits + 1
        if self.hits >= self.tilYellow and self.hits < self.tilGreen then
            self.animation:play("YELLOW")
        elseif self.hits == self.tilGreen then
            self.animation:play("GREEN")
            self:whenGreen()
        end
    end)
end

function TrafficLight:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y-1, 6, 3)
    self.hoverAnim:draw()
    Entity.draw(self)
end

function TrafficLight:whenGreen()
 --
end