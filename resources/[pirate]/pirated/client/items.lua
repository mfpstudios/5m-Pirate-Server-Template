-- Item logic for Rum
RegisterNetEvent('pirated:drinkRum')
AddEventHandler('pirated:drinkRum', function()
    local ped = PlayerPedId()
    
    -- Animation
    RequestAnimDict("amb@world_human_drinking@coffee@male@idle_a")
    while not HasAnimDictLoaded("amb@world_human_drinking@coffee@male@idle_a") do
        Citizen.Wait(10)
    end
    TaskPlayAnim(ped, "amb@world_human_drinking@coffee@male@idle_a", "idle_a", 8.0, -8.0, 2000, 49, 0, false, false, false)
    
    Citizen.Wait(2000)
    
    -- Heal
    SetEntityHealth(ped, GetEntityMaxHealth(ped))
    
    -- Drunk Effect
    SetTimecycleModifier("Drunk")
    SetPedIsDrunk(ped, true)
    ShakeGameplayCam("DRUNK_SHAKE", 1.5)
    
    exports["pirated"]:ShowNotification("~y~Du hast Rum getrunken! Fühlt sich gut an... hic!")
    
    -- Sober up after 30 seconds
    Citizen.Wait(30000)
    ClearTimecycleModifier()
    SetPedIsDrunk(ped, false)
    StopGameplayCamShaking(true)
end)
