RegisterNetEvent('pirate_skin:saveSkin')
AddEventHandler('pirate_skin:saveSkin', function(skinData)
    local src = source
    local Player = exports["pirated"]:GetPlayerFromId(src)
    if Player then
        Player:setSkin(skinData)
    end
end)

RegisterNetEvent('pirate_skin:registerCharacter')
AddEventHandler('pirate_skin:registerCharacter', function(fname, lname, gender)
    local src = source
    local Player = exports["pirated"]:GetPlayerFromId(src)
    if Player then
        Player:setCharacter(fname, lname, gender)
        Player:showNotification("Willkommen Kapt'n " .. lname .. "!")
    end
end)

RegisterNetEvent('pirate_skin:requestCharData')
AddEventHandler('pirate_skin:requestCharData', function()
    local src = source
    local Player = exports["pirated"]:GetPlayerFromId(src)
    if Player then
        TriggerClientEvent('pirate_skin:openCharEditor', src, Player.firstname, Player.lastname, Player.gender)
    end
end)
