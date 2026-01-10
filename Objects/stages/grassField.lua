GrassField = Stage:extend()
local player
local camera
local trafficLight
local stupidPeopleOnTheCrosswalk = {}
local stupidPeopleOnTheCrosswalk2 = {}
local sec

function GrassField:new()
    Stage.new(self)
end

function GrassField:load()
    print("GRASS FIELD MAP LOADED!!!")
    self.name = "Level_0"
    player = Player(96, 96)
    camera = Camera(0, 0, 1)
    trafficLight = TrafficLight(16, 10, 12, 4)
    trafficLight.whenGreen = function ()
        for _, v in pairs(stupidPeopleOnTheCrosswalk) do
            v:outOfTheWay()
        end
    end
    AddObject(self.objects, player)
    AddObject(self.objects, trafficLight)

    for i=1, 2 do
        local p = Pedestrian(math.random(20, 172), math.random(0, 30), 1)
        table.insert(stupidPeopleOnTheCrosswalk, p)
        AddObject(self.objects, p)
    end
    for i=1, 2 do
        local p = Pedestrian(math.random(20, 172), math.random(0, 30), -1)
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
    sec:addEntities(self.objects)
end
function GrassField:update(dt)
    --camera:follow(player.x, player.y, true, dt, 15)
    camera.y = camera.y - 8 * dt
    camera:clamp(0, -288, 192, 192)

    for i=1, #self.objects do
        if self.objects[i] then
            self.objects[i]:update(dt)
        end
    end

    if Input.justPressed("TEST") then
        --ChangeStage(Stages.GRASSFIELD)
        for k, v in pairs(self.objects) do
            print(k, v)
        end
    end
end
function GrassField:draw()
    love.graphics.clear(25/255, 60/255, 62/255)

    camera:start()
        UpdateObjectsZ(self.objects)
        sec:draw()
        for i=1, #self.objects do
            if self.objects[i] then
                self.objects[i]:draw()
            end
        end
    camera:finish()
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
    love.graphics.print("FPS: "..love.timer.getFPS(), 2, 2)
    love.graphics.printf(tostring(Score), 96, 172, 300, "center", 0, 1, 1, 150)
end
