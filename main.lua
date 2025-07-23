love.graphics.setDefaultFilter("nearest", "nearest")

require("Engine.game")
StartUpGame()

local player = Player(96, 96)
PlayerRef = player
local sAb = SockAndBuskin(96, 0)
local camera = Camera(0, 0, 1)
for i=0, 4 do
    AddObject(Objects, Points(8 + 16*i, 8))
end
AddObject(Objects, player)
AddObject(Objects, sAb)
local s = Spawner(8, 8, "SAB", false, 1)
AddObject(Objects, s)

function love.load()
    -- Wall test
    local w = Utils.createCollider(32, 0, 5, 192)
    w.draw = function ()
        love.graphics.rectangle("fill", w.x, w.y, 5, 192)
        Entity.draw(w)
    end
    --AddObject(Objects, w)
end

function love.update(dt)

    camera:follow(player.x, player.y, true, dt, 10)
    camera:clamp(0, -192, 192, 192)

    for i=1, #Objects do
        if Objects[i] then -- The obj destroy problem fixed with a simple "if".
        -- Checks it isn't a nil value
            Objects[i]:update(dt)
        end
    end

    if Input.justPressed("INTERACT") then
        ShowCollisions()
    end
    
    CheckAllCollisions()
    Input.resetKeyStates()
end

function love.draw()
    Push:start()
        camera:start()
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
            love.graphics.setColor(0, 1, 0.5, 1)
            love.graphics.ellipse("fill", 96, -96, 8, 12)
            love.graphics.setColor(1, 1, 1, 1)
            --love.graphics.print(tostring(Score), 96, 192-20, 0, 1, 1)

            --player:draw()
            for i=1, #Objects do
                if Objects[i] then
                    Objects[i]:draw()
                end
            end
        camera:finish()

        love.graphics.printf(tostring(Score), 96, 172, 300, "center", 0, 1, 1, 150)

    Push:finish()
end

function love.resize(w, h)
    Push:resize(w, h)
end