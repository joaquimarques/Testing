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
local point = Points(8, 8)
AddObject(Objects, player)
AddObject(Objects, sAb)
AddObject(Objects, point)

function love.load()
end

function love.keypressed(key)
    if key == "j" and player then
        --AddObject(Objects, Bullet(player.x, player.y))
    end
    if key == "k" then
        ShowCollisions()
    end
end

function love.update(dt)
    CheckAllCollisions()
    for i=1, #Objects do
        if Objects[i] then -- The obj destroy problem fixed with a simple "if".
        -- Checks it isn't a nil value
            Objects[i]:update(dt)
        end
    end
end

function love.draw()
    Push:start()
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.setFont(love.graphics.newFont("Assets/Igiari.ttf", 32))
        love.graphics.print("Caçarola: The Game", 320, 0, 0, 1, 1)

        --player:draw()
        for i=1, #Objects do
            if Objects[i] then
                Objects[i]:draw()
            end
        end
    Push:finish()
end

function love.resize(w, h)
    Push:resize(w, h)
end