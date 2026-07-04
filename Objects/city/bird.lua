---@class Bird:Entity
Bird = Entity:extend()

function Bird:new(x, y, height)
    Entity.new(self, x, y)
    self.height = height or 40
    self.state = 0
    self:setPivot(8, 8+height)
    self:setHitbox(-4, -4, 8, 8)
    self:setupAnimation(Assets.CITY_BIRD, 3, 1)
    self:addAnimation("FLY", {1, 2}, 12, true)
    self:addAnimation("SHIT", {3}, 12, false)
    self.animation:play("FLY")
end

function Bird:update(dt)
    Entity.update(self, dt)
    if self.state == 0 then
        self.x = self.x - 16 * dt
    end

    IsOverlappingClass(self, Player, function (en)
        if self.state == 0 then
            self.state = 1
            self.animation:play("SHIT")
            self:shake(3.5, 20)
        end
    end)
end

function Bird:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y, 5, 2)
    Entity.draw(self)
end