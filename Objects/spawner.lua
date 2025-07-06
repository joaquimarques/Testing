Spawner = Entity:extend()

function Spawner:new(x, y, spawnable, automatic, delay)
    Entity.new(self, x, y)
    self:setSprite("Assets/spawner_base.png")
    self:setPivot(8, 8)
    self:setHitbox(-8, -8, 16, 16)

    self.spawnablesTable = {
        ["SAB"] = SockAndBuskin,
        ["POINTS"] = Points
    }
    self.spawnable = self.spawnablesTable[spawnable]
    self.automatic = automatic or false
    self.spawnDelay = delay or 1
    self.spawnTimer = self.spawnDelay
    self.ballPos = Vector(0, -4)
    self.timer = 0
end

function Spawner:update(dt)
    Entity.update(self, dt)
    self.timer = self.timer + dt
    self.ballPos.x = math.cos(self.timer*9)*2.5
    self.ballPos.y = -7 + math.sin(self.timer*3)*5

    if self.automatic then
        self.spawnTimer = self.spawnTimer - dt
        if self.spawnTimer <= 0 then
            self.spawnTimer = self.spawnDelay
            self:spawn(self.x, self.y)
        end
    end
end

function Spawner:draw()
    Entity.draw(self)
    love.graphics.draw(love.graphics.newImage("Assets/spawner_ball.png"), self.ballPos.x, self.ballPos.y)
end

function Spawner:spawn(x, y, ...)
    local s = self.spawnable(self.x+x, self.y+y, ...)
    AddObject(Objects, s)

    if self.spawnable:is(SockAndBuskin) then
        print("SAB")
    end

    return s
end

function Spawner:setAutomaticSpawn(activate, delay)
    self.automatic = activate
    self.spawnDelay = delay
    self.spawnTimer = self.spawnDelay
end