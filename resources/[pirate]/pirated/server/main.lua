-- When a player connects and their character spawns
RegisterNetEvent("pirated:playerJoined")
AddEventHandler("pirated:playerJoined", function()
    local src = source
    local identifier = nil
    
    for i=0, GetNumPlayerIdentifiers(src)-1 do
        local id = GetPlayerIdentifier(src, i)
        if string.find(id, "license:") or string.find(id, "steam:") then
            identifier = id
            break
        end
    end
    
    if not identifier then
        identifier = "unknown:" .. src
    end
    
    local Player = Pirated.CreatePlayer(src, identifier)
    
    TriggerClientEvent("pirated:playerLoaded", src, {
        gold = Player.gold,
        skin = Player.skin,
        firstname = Player.firstname,
        lastname = Player.lastname,
        gender = Player.gender,
        inventory = Player.inventory
    })
    
    if Player.firstname then
        Player:showNotification("Willkommen Kapt'n " .. Player.lastname .. "! Du hast ~y~" .. Player.gold .. " Goldmünzen~w~.")
    else
        Player:showNotification("Willkommen auf dem Piraten-Server!")
    end
end)

AddEventHandler("playerDropped", function(reason)
    local src = source
    if Pirated.Players[src] then
        Pirated.Players[src] = nil
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10000)
        local count = 0
        for _, _ in pairs(Pirated.Players) do
            count = count + 1
        end
        TriggerClientEvent("pirated:updatePlayerCount", -1, count)
    end
end)

RegisterNetEvent('pirated:useItem')
AddEventHandler('pirated:useItem', function(itemName)
    local src = source
    local Player = Pirated.GetPlayerFromId(src)
    if Player then
        TriggerEvent('pirated:onItemUse', src, itemName)
    end
end)
