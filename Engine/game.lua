require("Engine.require")
function StartUpGame()
    Push = require("Lib.push")

    VIRTUAL_WITDH, VIRTUAL_HEIGHT = 192, 192
    WINDOW_WIDTH, WINDOW_HEIGHT = 768, 768
    Push:setupScreen(VIRTUAL_WITDH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {vsync=true, resizable=true})
    FPSCap = 120

    RequireAll()

    love.math.setRandomSeed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())

    WindowFocused = true
    Stages = {
        GRASSFIELD = GrassField,
        THEATER = nil
    }
    CurrentStage = nil
    ChangeStage(Stages.GRASSFIELD)

    -- Globals
    PlayerRef = nil
    Score = 0
end

function ChangeStage(to)
    CurrentStage = to()
    CurrentStage:load()
end

function ResetStage()
end