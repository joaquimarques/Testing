function RequireAll()
    -- Engine
    require("Engine.entityManager")
    require("Engine.utils")
    require("Engine.assets")
    require("Engine.object")
    require("Engine.stage")
    require("Engine.stageSector")
    require("Engine.vector")
    require("Engine.input")
    require("Engine.camera")
    require("Engine.sprite")
    require("Engine.entity")
    --Signal = require("Engine.signal")
    
    -- Objects
    require("Objects.bullet")
    require("Objects.player")
    require("Objects.sockAndBuskin")
    require("Objects.points")
    require("Objects.spawner")
    require("Objects.chest")
    
    require("Objects.city.trafficLight")
    require("Objects.city.pedestrian")
    require("Objects.city.car")
    require("Objects.city.bird")

    -- Stages
    require("Objects.stages.grassField")
end