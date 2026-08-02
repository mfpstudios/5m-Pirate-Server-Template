local isInventoryOpen = false
local myInventory = {}

RegisterNetEvent('pirated:playerLoaded')
AddEventHandler('pirated:playerLoaded', function(data)
    if data.inventory then
        myInventory = data.inventory
    end
end)

RegisterNetEvent('pirated:updateInventory')
AddEventHandler('pirated:updateInventory', function(inv)
    myInventory = inv
    if isInventoryOpen then
        SendNUIMessage({
            action = "updateInventory",
            inventory = myInventory
        })
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if IsControlJustPressed(0, 243) then -- Key 'I'
            if not isInventoryOpen then
                isInventoryOpen = true
                SetNuiFocus(true, true)
                SendNUIMessage({
                    action = "openInventory",
                    inventory = myInventory
                })
            end
        end
    end
end)

RegisterNUICallback('closeInventory', function(data, cb)
    isInventoryOpen = false
    SetNuiFocus(false, false)
    cb({ok = true})
end)

RegisterNUICallback('useItem', function(data, cb)
    TriggerServerEvent('pirated:useItem', data.item)
    isInventoryOpen = false
    SetNuiFocus(false, false)
    cb({ok = true})
end)
