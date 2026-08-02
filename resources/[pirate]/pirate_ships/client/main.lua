RegisterCommand("spawnschiff", function(source, args)
    local modelName = args[1] or "victory"
    local hash = GetHashKey(modelName)
    
    if not IsModelInCdimage(hash) or not IsModelAVehicle(hash) then
        exports["pirated"]:ShowNotification("~r~Ungueltiges Schiffsmodell!")
        return
    end
    
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Citizen.Wait(10)
    end
    
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)
    
    -- Spawn a bit in front of the player
    local forwardX = pos.x + math.sin(math.rad(-heading)) * 15.0
    local forwardY = pos.y + math.cos(math.rad(-heading)) * 15.0
    
    local vehicle = CreateVehicle(hash, forwardX, forwardY, pos.z, heading, true, false)
    SetPedIntoVehicle(ped, vehicle, -1)
    
    SetModelAsNoLongerNeeded(hash)
    exports["pirated"]:ShowNotification("~g~Schiff '" .. modelName .. "' gespawnt!")
    
    -- If it's the HMS Victory, add a hint for extras
    if modelName == "victory" then
        Citizen.Wait(2000)
        exports["pirated"]:ShowNotification("~y~Tipp:~w~ Nutze ein Trainer-Menü (Vehicle Extras), um Segel und Kanonen ein-/auszublenden!")
    end
end, false)
