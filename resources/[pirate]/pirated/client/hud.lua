RegisterNetEvent('pirated:playerLoaded')
AddEventHandler('pirated:playerLoaded', function(data)
    SendNUIMessage({
        action = "updateHud",
        gold = data.gold,
        firstname = data.firstname,
        lastname = data.lastname
    })
end)

RegisterNetEvent('pirated:updatePlayerCount')
AddEventHandler('pirated:updatePlayerCount', function(count)
    SendNUIMessage({
        action = "updatePlayerCount",
        count = count
    })
end)

RegisterNetEvent('pirated:showNotification')
AddEventHandler('pirated:showNotification', function(msg)
    SendNUIMessage({
        action = "showNotification",
        message = msg
    })
end)
