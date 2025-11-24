---@class Spawner: Entity
Spawner = Entity:extend()

function Spawner:new(x, y, spawnable, automatic, delay, offset)
    Entity.new(self, x, y)
    self:setSprite("Assets/spawner_base.png")
    self:setPivot(8, 16)
    self:setHitbox(-7, -10, 14, 10)
    self.collisionOn = true

    self.spawnable = spawnable
    self.automatic = automatic or false
    self.spawnDelay = delay or 1
    self.spawnTimer = self.spawnDelay
    self.spawnOffset = offset or Vector(0, 0)
    self.ballPos = Vector(0, 0)
    self.timer = 0
    self.paused = false
    self.hp = 8

    self.spawnSound = love.audio.newSource('Assets/spawn_sfx.wav', 'static')
    self.spawnSound:setVolume(0.25)
end

function Spawner:update(dt)
    Entity.update(self, dt)
    self.timer = self.timer + dt
    self.ballPos.x = -8 + math.cos(self.timer*2)*2
    self.ballPos.y = -25 + math.sin(self.timer*4)*5

    if self.automatic then
        if not self.paused then
           self.spawnTimer = self.spawnTimer - dt
        end
        if self.spawnTimer <= 0 then
            self.spawnTimer = self.spawnDelay
            self:spawn(self.x+self.spawnOffset.x, self.y+self.spawnOffset.y)
        end
    end

    IsOverlappingClass(self, Bullet, function(en)
        self.hp = self.hp - 1
        en:destroy(CurrentStage.objects)
        end)

    if self.hp <= 0 then
        self:destroy(CurrentStage.objects)
    end
end

function Spawner:draw()
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.ellipse("fill", self.x, self.y, 7, 3)
    Entity.draw(self)
    love.graphics.draw(love.graphics.newImage("Assets/spawner_ball.png"), self.x+self.ballPos.x, self.y+self.ballPos.y)
end

function Spawner:spawn(x, y, ...)
    self.spawnSound:stop()
    self.spawnSound:play()
    local s = self.spawnable(x, y, ...)
    AddObject(CurrentStage.objects, s)
    return s
end

function Spawner:setAutomaticSpawn(activate, delay)
    self.automatic = activate
    self.spawnDelay = delay
    self.spawnTimer = self.spawnDelay
end
