---@diagnostic disable: assign-type-mismatch
require("Engine.require")
Push = require("Lib.push")
Json = require("Lib.json")

function StartUpGame()
    VIRTUAL_WITDH, VIRTUAL_HEIGHT = 192, 192
    WINDOW_WIDTH, WINDOW_HEIGHT = 768, 768
    Push:setupScreen(VIRTUAL_WITDH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {vsync=false, resizable=false})
    FPSCap = 120

    RequireAll()

    love.math.setRandomSeed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())
    math.randomseed(os.clock())

    WindowFocused = true
    StringToObject = {
        ["SockAndBuskin"] = SockAndBuskin,
        ["Points"] = Points,
        ["Player"] = Player,
        ["Chest"] = Chest,
        ["Spawner"] = Spawner
    }
    Stages = {
        GRASSFIELD = GrassField,
        CITY = nil,
        THEATER = nil
    }
    CurrentStage = nil

    -- Globals
    PlayerRef = nil
    Score = 0
end

function ChangeStage(to)
    CurrentStage = to()
end

function ResetStage()
end