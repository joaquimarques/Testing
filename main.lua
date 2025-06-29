love.graphics.setDefaultFilter("nearest", "nearest")

love.math.setRandomSeed(os.clock())
math.randomseed(os.clock())

require("Engine.game")
StartUpGame()

VIRTUAL_WITDH, VIRTUAL_HEIGHT = 192, 192
WINDOW_WIDTH, WINDOW_HEIGHT = 768, 768
Push:setupScreen(VIRTUAL_WITDH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {vsync=true, resizable=true})

local player = Player(96, 96)
local sAb = SockAndBuskin(96, 0, player)
local camera = Camera(0, 0)
for i=0, 4 do
    AddObject(Objects, Points(8 + 16*i, 8))
end
AddObject(Objects, player)
AddObject(Objects, sAb)

function love.load()
    
end

local pos = 0

function love.update(dt)
    CheckAllCollisions()
    for i=1, #Objects do
        if Objects[i] then -- The obj destroy problem fixed with a simple "if".
        -- Checks it isn't a nil value
            Objects[i]:update(dt)
        end
    end

    if Input.justPressed("INTERACT") then
        ShowCollisions()
        pos = pos + 1
        print(string.sub("Olá!", 0, pos))
    end

    Input.resetKeyStates()
end

function love.draw()
    Push:start()
    love.graphics.printf(tostring(Score), 96, 172, 300, "center", 0, 1, 1, 150)
        camera:start()
            love.graphics.translate(1, 0)
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 16))
            --love.graphics.print(tostring(Score), 96, 192-20, 0, 1, 1)

            --player:draw()
            for i=1, #Objects do
                if Objects[i] then
                    Objects[i]:draw()
                end
            end
        camera:finish()
    Push:finish()
end

function love.resize(w, h)
    Push:resize(w, h)
end