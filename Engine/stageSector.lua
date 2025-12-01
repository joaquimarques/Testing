StageSector = Object:extend()

function StageSector:new(mapFolder, stage, x, y)
    self.x, self.y = x, y
    self.data = Json.decode(Utils.readTextFile(mapFolder.."/data.json"))

    self.bg = love.graphics.newImage(mapFolder.."/Background.png")
    self.fg = love.graphics.newImage(mapFolder.."/Foreground.png")
end

function StageSector:addEntities(tbl)
    for _, v in pairs(self.data.entities) do
        for i=1, #v do
            local obj
            if v[i].id == "Chest" then
                obj = Chest(v[i].x, v[i].y, StringToObject[v[i].customFields.Spawnables], v[i].customFields.Points)
            elseif v[i].id == "Spawner" then
                obj = Spawner(v[i].x, v[i].y, StringToObject[v[i].customFields.Spawnables], v[i].customFields.Automatic, v[i].customFields.Delay, Vector(v[i].customFields.SpawnOffsetX,v[i].customFields.SpawnOffsetY))
            end
            AddObject(tbl, obj)
        end
    end
end

function StageSector:draw()
    love.graphics.draw(self.bg)
    love.graphics.draw(self.fg)
end

