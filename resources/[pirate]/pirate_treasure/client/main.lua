local isHunting = false
local treasureBlip = nil
local treasureProp = nil
local treasureCoords = {
    vector3(4966.5, -5150.3, 2.5), -- Cayo Perico Beach 1
    vector3(5021.2, -5178.6, 2.0), -- Cayo Perico Beach 2
    vector3(5091.9, -5110.1, 3.5), -- Cayo Perico Rocks
    vector3(4900.5, -4930.2, 5.0), -- Cayo Perico Inner
    vector3(5143.2, -4718.5, 5.0)  -- Cayo Perico North Beach
}
local currentTreasureTarget = nil

RegisterNetEvent('pirate_treasure:startHunt')
AddEventHandler('pirate_treasure:startHunt', function()
    if isHunting then
        exports["pirated"]:ShowNotification("~r~Du suchst bereits nach einem Schatz!")
        return
    end
    
    isHunting = true
    
    -- Pick random location
    currentTreasureTarget = treasureCoords[math.random(#treasureCoords)]
    
    -- Add Blip (Radius zone)
    treasureBlip = AddBlipForRadius(currentTreasureTarget.x, currentTreasureTarget.y, currentTreasureTarget.z, 50.0)
    SetBlipHighDetail(treasureBlip, true)
    SetBlipColour(treasureBlip, 1) -- Red
    SetBlipAlpha(treasureBlip, 128)
    
    exports["pirated"]:ShowNotification("~y~Eine rote Markierung auf deiner Karte zeigt den ungefähren Ort eines Schatzes auf der Insel!")
    
    -- Spawn prop
    Citizen.CreateThread(function()
        local hash = GetHashKey("prop_box_wood02a_pu")
        RequestModel(hash)
        while not HasModelLoaded(hash) do Wait(10) end
        
        treasureProp = CreateObject(hash, currentTreasureTarget.x, currentTreasureTarget.y, currentTreasureTarget.z - 1.0, false, false, false)
        PlaceObjectOnGroundProperly(treasureProp)
        FreezeEntityPosition(treasureProp, true)
        
        -- Hunt loop
        while isHunting do
            Citizen.Wait(0)
            local ped = PlayerPedId()
            local pos = GetEntityCoords(ped)
            local dist = #(pos - currentTreasureTarget)
            
            if dist < 2.0 then
                -- Draw 3D Text
                SetTextFont(0)
                SetTextProportional(1)
                SetTextScale(0.0, 0.4)
                SetTextColour(255, 255, 255, 255)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(1, 0, 0, 0, 255)
                SetTextDropShadow()
                SetTextOutline()
                local text = "Druecke [E] um den Schatz auszugraben"
                SetDrawOrigin(currentTreasureTarget.x, currentTreasureTarget.y, currentTreasureTarget.z + 1.0, 0)
                BeginTextCommandDisplayText("STRING")
                AddTextComponentSubstringPlayerName(text)
                EndTextCommandDisplayText(0.0, 0.0)
                ClearDrawOrigin()
                
                if IsControlJustPressed(0, 38) then -- 'E'
                    -- Dig Animation
                    RequestAnimDict("random@burial")
                    while not HasAnimDictLoaded("random@burial") do Wait(10) end
                    TaskPlayAnim(ped, "random@burial", "a_burial", 8.0, -8.0, 5000, 1, 0, false, false, false)
                    
                    Citizen.Wait(5000)
                    
                    TriggerServerEvent('pirate_treasure:foundTreasure')
                    
                    -- Cleanup
                    DeleteEntity(treasureProp)
                    RemoveBlip(treasureBlip)
                    isHunting = false
                    treasureProp = nil
                    treasureBlip = nil
                end
            end
        end
    end)
end)
