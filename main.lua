love.graphics.setDefaultFilter("nearest", "nearest")

require("Engine.game")
StartUpGame()

local player = Player(96, 96)
local sAb = SockAndBuskin(96, 0, player)
local camera = Camera(0, 0, Vector(1, 1))
for i=0, 4 do
    AddObject(Objects, Points(8 + 16*i, 8))
end
AddObject(Objects, player)
AddObject(Objects, sAb)

function love.load()
    
end

function love.update(dt)
    CheckAllCollisions()

    camera:follow(sAb.x, sAb.y, true, dt, 10)
    camera:clamp(0, 0, 192, 384)

    for i=1, #Objects do
        if Objects[i] then -- The obj destroy problem fixed with a simple "if".
        -- Checks it isn't a nil value
            Objects[i]:update(dt)
        end
    end

    if Input.justPressed("INTERACT") then
        ShowCollisions()
    end

    Input.resetKeyStates()
end

function love.draw()
    Push:start()
        camera:start()
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
            love.graphics.setColor(0, 1, 0.5, 1)
            love.graphics.ellipse("fill", 96, 192+12, 8, 12)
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