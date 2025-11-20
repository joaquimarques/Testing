love.graphics.setDefaultFilter("nearest", "nearest")

require("Engine.game")
StartUpGame()

local player = Player(96, 96)
PlayerRef = player
local sAb = SockAndBuskin(96, 0)
local camera = Camera(0, 0, 1)
for i=0, 5 do
    local p = Points(8 + 16*i, 8)
    AddObject(Objects, p)
    --print(p)
end
AddObject(Objects, player)
AddObject(Objects, sAb)
local s = Spawner(8, 32, SockAndBuskin, true, 6.5)
AddObject(Objects, s)
local chest = Chest(90, 20, Points, 0)
AddObject(Objects, chest)

function love.load()
    -- Wall test
    local w = Utils.createCollider(32, 80, 5, 112)
    w.draw = function ()
        love.graphics.rectangle("fill", w.x, w.y, 5, 112)
        Entity.draw(w)
    end
    AddObject(Objects, w)
    print(Utils.moveToward(0, 1, 0.4))
end

function love.update(dt)
    camera:follow(player.x, player.y, true, dt, 10)
    camera:clamp(0, -192, 192, 192)

    --print(dt)
    for i=1, #Objects do
        if Objects[i] then -- The obj destroy problem fixed with a simple "if".
        -- Checks it isn't a nil value
            Objects[i]:update(dt)
        end
    end

    if Input.justPressed("INTERACT") then
        ShowCollisions()
        UpdateObjectsZ()
        CheckObjectsIDs(Objects)
        --UpdateObjectsZ()
    end
    
    --CheckAllCollisions()
    Input.resetKeyStates()
end

function love.draw()
    Push:start()
        camera:start()
            -- everything that's not camera fixed must be drawn in here
            love.graphics.setColor(0, 1, 0.5, 1)
            love.graphics.ellipse("fill", 96, -96, 8, 12)
            love.graphics.setColor(1, 1, 1, 1)
            
            UpdateObjectsZ()
            for i=1, #Objects do
                if Objects[i] then
                    Objects[i]:draw()
                end
            end
        camera:finish()
        
        -- UI and other camera fixed things must be drawn outside
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
        love.graphics.print("FPS: "..love.timer.getFPS(), 2, 2)
        love.graphics.printf(tostring(Score), 96, 172, 300, "center", 0, 1, 1, 150)

    Push:finish()
end

function love.resize(w, h)
    Push:resize(w, h)
end