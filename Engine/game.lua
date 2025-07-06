require("Engine.require")
function StartUpGame()
    Push = require("Lib.push")
    Hump = require("Lib.hump")
    RequireAll()

    VIRTUAL_WITDH, VIRTUAL_HEIGHT = 192, 192
    WINDOW_WIDTH, WINDOW_HEIGHT = 768, 768
    Push:setupScreen(VIRTUAL_WITDH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {vsync=true, resizable=true})

    love.math.setRandomSeed(os.clock())
    math.randomseed(os.clock())

    -- Globals
    Objects = {}
    Score = 0
end