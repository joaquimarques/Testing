function RequireAll()
    -- Engine
    require("Engine.entityManager")
    require("Engine.utils")
    require("Engine.object")
    require("Engine.stage")
    require("Engine.stageSector")
    require("Engine.vector")
    require("Engine.input")
    require("Engine.camera")
    require("Engine.sprite")
    require("Engine.entity")
    
    -- Objects
    require("Objects.bullet")
    require("Objects.player")
    require("Objects.sockAndBuskin")
    require("Objects.points")
    require("Objects.spawner")
    require("Objects.chest")
    
    require("Objects.city.trafficLight")
    require("Objects.city.pedestrian")

    -- Stages
    require("Objects.stages.grassField")
end