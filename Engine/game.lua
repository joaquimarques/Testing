require("Engine.require")
function StartUpGame()
    Push = require("Lib.push")
    --Tick = require("Lib.tick")
    RequireAll()

    VIRTUAL_WITDH, VIRTUAL_HEIGHT = 192, 192
    WINDOW_WIDTH, WINDOW_HEIGHT = 768, 768
    Push:setupScreen(VIRTUAL_WITDH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {vsync=true, resizable=true})
    FPSCap = 120

    love.math.setRandomSeed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())

    WindowFocused = true

    -- Globals
    PlayerRef = nil
    Score = 0
    Gamestates = {MENU = 0, PAUSED = 1, GAMEPLAY = 2}
end
