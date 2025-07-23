Utils = {}

DebugCollisions = false

function IsInTable(what, tbl)
    for i=1, #tbl do
        if what == tbl[i] then
            return true
        end
    end
    return false
end

function AddObject(tbl, obj)
    table.insert(tbl, obj)
    local i = #tbl
    obj.index = i
    --print("Adding object: "..i)
end
function RemoveObject(tbl, idx)
    table.remove(tbl, idx)
    --print("Removing object: "..idx)
    UpdateObjectsIndexes()
end
function CheckObjectsIndexes()
    print('\n')
    for _, k in ipairs(Objects) do
        print(k, k.index)
    end
end
function UpdateObjectsIndexes()
    for v, k in ipairs(Objects) do
        k.index = v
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
function CheckAllCollisions()
    for i, entity1 in ipairs(Objects) do
        for j=i+1, #Objects do
            local entity2 = Objects[j]
            if entity2 then
                if entity1:is(Entity) and entity2:is(Entity) then
                    if CheckCollision(entity1, entity2) then
                        if IsInTable(entity2.collisionLayer, entity1.collisionMask) and entity1.hitboxActive then
                            entity1:onCollision(entity2)
                        end
                        if IsInTable(entity1.collisionLayer, entity2.collisionMask) and entity2.hitboxActive then
                            entity2:onCollision(entity1)
                        end
                    end
                end
            end
        end
    end
end

function IsColliding(entity, class)
    local r = false
    for i, en in ipairs(Objects) do
        if entity and i ~= entity.index and en:is(class) and CheckCollision(entity, en) then
            r = true
        end
    end
    return r
end
function IsCollidingAheadX(entity, class)
    local r = false
    for i, en in ipairs(Objects) do
        local x1, y1 = entity.x+entity.hitboxX+entity.velocity.x, entity.y+entity.hitboxY
        local w1, h1 = entity.hitboxW, entity.hitboxH
        local x2, y2 = en.x+en.hitboxX, en.y+en.hitboxY
        local w2, h2 = en.hitboxW, en.hitboxH
        if entity and i ~= entity.index and en:is(class) and CheckRectangleCollision(x1, y1, w1, h1, x2, y2, w2, h2) then
            r = true
        end
    end
    return r
end
function IsCollidingAheadY(entity, class)
    local r = false
    for i, en in ipairs(Objects) do
        local x1, y1 = entity.x+entity.hitboxX, entity.y+entity.hitboxY+entity.velocity.y
        local w1, h1 = entity.hitboxW, entity.hitboxH
        local x2, y2 = en.x+en.hitboxX, en.y+en.hitboxY
        local w2, h2 = en.hitboxW, en.hitboxH
        if entity and i ~= entity.index and en:is(class) and CheckRectangleCollision(x1, y1, w1, h1, x2, y2, w2, h2) then
            r = true
        end
    end
    return r
end

function Utils.createCollider(x, y, w, h)
    local c = Entity(x, y)
    c:setHitbox(0, 0, w, h)
    c.collisionLayer = "wall"
    c.collisionOn = true
    return c
end

function Utils.radToDeg(rad)
    return rad * 180/math.pi
end
function Utils.degToRad(deg)
    return deg * math.pi/180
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

function Utils.isOutOfBounds(x, y, camera)
    return x < camera.x or x > camera.x+camera.width or y < camera.y or y > camera.y+camera.height
end

function Utils.readTextFile(filename)
    local f, _ = love.filesystem.read(filename)
    return f
end

function SaveGame()

end

function LoadGame()
    
end
