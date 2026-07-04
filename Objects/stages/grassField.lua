GrassField = Stage:extend()

local player
local camera
local trafficLight
local stupidPeopleOnTheCrosswalk = {}
local sec

function GrassField:new()
    Stage.new(self)
end

function GrassField:load()
    print("GRASS FIELD MAP LOADED!!!")
    self.name = "Level_0"
    player = Player(96, 96)
    camera = Camera(0, 0, 1)
    trafficLight = TrafficLight(16, 10, 12, 2)
    trafficLight.whenGreen = function ()
        for _, v in pairs(stupidPeopleOnTheCrosswalk) do
            v:outOfTheWay()
        end
    end
    AddObject(self.objects, player)
    AddObject(self.objects, trafficLight)
    AddObject(self.objects, Bird(125, 140, 60))
    --AddObject(self.objects, Car(true))

    for i=1, 11 do
        local p = Pedestrian(i*16, math.random(-10, 0), Utils.chooseRandom({-1, 1}))
        p.extraParent = stupidPeopleOnTheCrosswalk
        table.insert(stupidPeopleOnTheCrosswalk, p)
        AddObject(self.objects, p)
    end

    -- Wall test
    local w = Utils.createCollider(40, -192, 112, 5)
    w.draw = function ()
        love.graphics.setColor(1, 0, 1, 1)
        love.graphics.rectangle("fill", w.x, w.y, 112, 5)
        Entity.draw(w)
    end
    AddObject(self.objects, w)

    sec = StageSector("Data/test_map2/simplified/Level_0/", self, 0, 0)
    --sec:addEntities(self.objects)
end
function GrassField:update(dt)
    --camera:follow(player.x, player.y, true, dt, 15)
    UpdateObjectsZ2(self.objects)
    camera.y = camera.y - 7 * dt
    camera:clamp(0, -288, 192, 192)

    for i=1, #self.objects do
        if self.objects[i] then
            self.objects[i]:update(dt)
        end
    end

    if Input.justPressed("TEST") then
        --
        AddObject(self.objects, Car(Utils.chooseRandom({true, false})))
        print(Utils.isOutOfBounds(player, camera))
    end
end
function GrassField:draw()
    love.graphics.clear(25/255, 60/255, 62/255)

    camera:start()
        --sec:draw()
        for i=1, #self.objects do
            if self.objects[i] then
                self.objects[i]:draw()
            end
        end
    camera:finish()

    love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
    if DebugCollisions then
        love.graphics.setColor(0, 0, 0, 0.5)
        love.graphics.rectangle("fill", 1, 1, 190, 60)
        love.graphics.setColor(1, 1, 1, 0.75)
        love.graphics.print("FPS: "..love.timer.getFPS(), 2, 2)
        love.graphics.print(string.format("Memory: %.2f kb", collectgarbage("count")), 2, 14)
        love.graphics.print("Objects: "..tostring(#self.objects), 2, 26)
    end
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(tostring(Score), 96, 172, 300, "center", 0, 1, 1, 150)
end
