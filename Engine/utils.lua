Utils = {}

DebugCollisions = false

function IsInTable(what, tbl)
    for i=1, #tbl do
        if tbl[i] and what == tbl[i] then
            return true
        end
    end
    return false
end
function DeepCloneTable(ogTable)
    -- http://lua-users.org/wiki/CopyTable
    local ogType = type(ogTable)
    local copy
    if ogType == "table" then
        copy = {}
        for ogKey, ogVal in next, ogTable, nil do
            copy[DeepCloneTable(ogKey)] = DeepCloneTable(ogVal)
        end
        setmetatable(copy, DeepCloneTable(getmetatable(ogTable)))
    else
        copy = ogTable
    end
    return copy
end
function GetIndexFromTable(what, tbl)
    for i=1, #tbl do
        if tbl[i] and what == tbl[i] then
            return i
        end
    end
end
function GetObjectActualIndex(idx, tbl)
    for i=1, #tbl do
        if tbl[i] and tbl[i].index and idx == tbl[i].index then
            return i
        end
    end
end

function CheckRectangleCollision(x1,y1,w1,h1, x2,y2,w2,h2)
    return x1 < x2+w2 and x2 < x1+w1 and y1 < y2+h2 and y2 < y1+h1
end
function CheckCollision(entity1, entity2)
    return CheckRectangleCollision(entity1.x+entity1.hitboxX, entity1.y+entity1.hitboxY, entity1.hitboxW, entity1.hitboxH, entity2.x+entity2.hitboxX, entity2.y+entity2.hitboxY, entity2.hitboxW, entity2.hitboxH)
end
function CheckCollisionAheadX(entity1, entity2)
    return entity1.x+entity1.hitboxW+entity1.appliedVelocity.x > entity2.x and entity1.x+entity1.appliedVelocity.x < entity2.x+entity2.hitboxW and entity1.y+entity1.hitboxH > entity2.y and entity1.y < entity2.y+entity2.hitboxH
end
function CheckCollisionAheadY(entity1, entity2)
    return entity1.x+entity1.hitboxW > entity2.x and entity1.x < entity2.x+entity2.hitboxW and entity1.y+entity1.hitboxH+entity1.appliedVelocity.y > entity2.y and entity1.y+entity1.appliedVelocity.y < entity2.y+entity2.hitboxH
end
function PlaceMeeting(x, y, w, h, entity2)
    return CheckRectangleCollision(x, y, w, h, entity2.x+entity2.hitboxX, entity2.y+entity2.hitboxY, entity2.hitboxW, entity2.hitboxH)
end

function ShowCollisions()
    DebugCollisions = not DebugCollisions
end

function IsColliding(entity, class)
    local r = false
    for i, en in ipairs(CurrentStage.objects) do
        if entity and i ~= entity.index and en:is(class) and CheckCollision(entity, en) then
            r = true
        end
    end
    return r
end
function IsCollidingAheadX(entity, class)
    local r = false
    for i, en in ipairs(CurrentStage.objects) do
        local x1, y1 = entity.x+entity.hitboxX+entity.velocity.x, entity.y+entity.hitboxY
        local w1, h1 = entity.hitboxW, entity.hitboxH
        local x2, y2 = en.x+en.hitboxX, en.y+en.hitboxY
        local w2, h2 = en.hitboxW, en.hitboxH
        if entity and i ~= entity.index and en:is(class) and CheckRectangleCollision(x1, y1, w1, h1, x2, y2, w2, h2) then
            if en.collisionOn then
                r = true
            end
        end
    end
    return r
end
function IsCollidingAheadY(entity, class)
    local r = false
    for i, en in ipairs(CurrentStage.objects) do
        local x1, y1 = entity.x+entity.hitboxX, entity.y+entity.hitboxY+entity.velocity.y
        local w1, h1 = entity.hitboxW, entity.hitboxH
        local x2, y2 = en.x+en.hitboxX, en.y+en.hitboxY
        local w2, h2 = en.hitboxW, en.hitboxH
        if entity and i ~= entity.index and en:is(class) and CheckRectangleCollision(x1, y1, w1, h1, x2, y2, w2, h2) then
            if en.collisionOn then
                r = true
            end
        end
    end
    return r
end
function IsOverlappingValue(x, y, w, h, class)
    local r = false
    for i, en in ipairs(CurrentStage.objects) do
        if en and en:is(Player)==false and en:is(class) and en.collisionOn and CheckRectangleCollision(x, y, w, h, en.x+en.hitboxX, en.y+en.hitboxY, en.hitboxW, en.hitboxH) then
            r = true
        end
    end
    return r
end
function IsOverlapping(entity, class)
    local r = false
    for i, en in ipairs(CurrentStage.objects) do
        if entity and i ~= entity.index and en:is(class) and CheckCollision(entity, en) then
            r = true
        end
    end
    return r
end
function IsOverlappingClass(entity, class, func)
    for i, en in ipairs(CurrentStage.objects) do
        if entity and entity.overlappingOn and i ~= entity.index and en:is(class) and en.overlappingOn then
            if CheckCollision(entity, en) then
               func(en)
            end
        end
    end
end
function IsOverlappingClasses(entity, classes, func) -- EX -> classes={Pedestrian, Player, SockAndBuskin}
    for i, en in ipairs(CurrentStage.objects) do
        if entity and entity.overlappingOn and i ~= entity.index then
            for _, class in pairs(classes) do
                if en:is(class) and en.overlappingOn then
                    if CheckCollision(entity, en) then
                       func(en) 
                    end
                end
            end
        end
    end
end

function Utils.createCollider(x, y, w, h)
    local c = Entity(x, y)
    c:setHitbox(0, 0, w, h)
    c.collisionLayer = "wall"
    c.collisionOn = true
    return c
end

function Utils.radToDeg(rad)
    return rad * 180 / math.pi
end
function Utils.degToRad(deg)
    return deg * math.pi / 180
end

function Utils.clamp(number, min, max)
    return math.max(min, math.min(number, max))
end

function Utils.lerp(initial, final, weight)
    return initial * (1 - weight) + final * weight
end
function Utils.inverseLerp(initial, final, weight)
    return Utils.clamp((weight - initial) / (final - initial))
end
function Utils.lerpAngle(initial, final, weight)
    local tau = 2 * math.pi
    local d = math.fmod(final - initial, tau)
    local difference = math.fmod(2.0 * d, tau - d)
    return initial + difference * weight
end
function Utils.sign(x)
    local y = 0
    if x < 0 then
        y = -1
    elseif x > 0 then
        y = 1
    else
        y = 0
    end
    return y
end
function Utils.moveToward(initial, final, weight)
    local dif = final - initial
    local a = initial + Utils.sign(dif) * weight
    if math.abs(dif) <= weight then
        a = final
    end
    return a
end

function Utils.spriteQuad(spritesheet, x, y, w, h)
    return love.graphics.newQuad(x, y, w, h, love.graphics.newImage(spritesheet))
end

function Utils.chooseRandom(tbl)
    return tbl[math.random(1, #tbl)]
end

function Utils.isOutOfBounds(entity, camera)
    return entity.x+entity.hitboxX+entity.hitboxW < camera.x or entity.x+entity.hitboxX > camera.x+camera.width or entity.y+entity.hitboxY+entity.hitboxH < camera.y or entity.y+entity.hitboxY > camera.y+camera.height
end
function Utils.lineIntersection(x1,y1,x2,y2, x3,y3,x4,y4)
    -- https://www.jeffreythompson.org/collision-detection/line-line.php
    local inter = false
    local uA = ((x4-x3)*(y1-y3) - (y4-y3)*(x1-x3)) / ((y4-y3)*(x2-x1) - (x4-x3)*(y2-y1))
    local uB = ((x2-x1)*(y1-y3) - (y2-y1)*(x1-x3)) / ((y4-y3)*(x2-x1) - (x4-x3)*(y2-y1))
    if uA >= 0 and uA <= 1 and uB >= 0 and uB <= 1 then
        --local intersecX = x1 + (uA * (x2-x1))
        --local intersecY = y1 + (uA * (y2-y1))
        -- ^ I can have the intersection position if I want to
        inter = true
    end
    return inter
end
function Utils.lineOfSight(x1,y1,x2,y2, rx,ry,rw,rh)
    local lineofsight = false
    local top = Utils.lineIntersection(x1,y1,x2,y2, rx,ry,rx+rw,ry)
    local bottom = Utils.lineIntersection(x1,y1,x2,y2, rx,ry+rh,rx+rw,ry+rh)
    local left = Utils.lineIntersection(x1,y1,x2,y2, rx,ry,rx,ry+rh)
    local right = Utils.lineIntersection(x1,y1,x2,y2, rx+rw,ry,rx+rw,ry+rh)
    if top or bottom or left or right then
        lineofsight = true
    end
    return lineofsight
end

function Utils.readTextFile(filename)
    local f, _ = love.filesystem.read(filename)
    return f
end

function SaveGame()

end

function LoadGame()
    
end
