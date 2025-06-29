-- Based on SkyVaultGames tutorial
-- https://youtu.be/g0hxdBD2rQc?si=mLnooLD6DsTcDkXb
Input = {}

local keyStates = {}
local keyBinds = {
    ["RIGHT"] = "d",
    ["LEFT"] = "a",
    ["DOWN"] = "s",
    ["UP"] = "w",

    ["SHOOT"] = "j",
    ["INTERACT"] = "k"
}

local function actionToKey(actionName)
    return keyBinds[actionName]
end

function Input.pressed(action)
    local key = actionToKey(action)
    return love.keyboard.isDown(key)
end

function Input.justPressed(key)
    local now = Input.pressed(key)
    if keyStates[key] then
        local last = keyStates[key].last
        keyStates[key].now = now
        return now and not last
    else
        keyStates[key] = {now = now, last = false}
        return now
    end
end

function Input.released(key)
    local now = Input.pressed(key)
    if keyStates[key] then
        local last = keyStates[key].last
        keyStates[key].now = now
        return not now and last
    else
        keyStates[key] = {now = now, last = false}
        return now
    end
end

function Input.resetKeyStates()
    for key, _  in pairs(keyStates) do
        keyStates[key].last = keyStates[key].now
    end
end

function Input.getAxis(negAction, posAction)
    local neg = Input.pressed(negAction) and 1 or 0
    local pos = Input.pressed(posAction) and 1 or 0
    return pos - neg
end

function Input.getVector(negX, posX, negY, posY, normalize)
    local x = Input.getAxis(negX, posX)
    local y = Input.getAxis(negY, posY)

    local v = Vector(x, y)
    if normalize == true then
        v = v:normalized()
    end
    return v
end
