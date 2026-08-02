-- Server logic to handle item usage
AddEventHandler('pirated:onItemUse', function(source, itemName)
    local Player = exports["pirated"]:GetPlayerFromId(source)
    if not Player then return end
    
    if itemName == "rum" then
        if Player:removeItem("rum", 1) then
            TriggerClientEvent('pirated:drinkRum', source)
        end
    elseif itemName == "schatzkarte" then
        if Player:removeItem("schatzkarte", 1) then
            TriggerEvent('pirate_treasure:startHunt', source)
        end
    end
end)

-- Command to test giving items
RegisterCommand('giveitem', function(source, args)
    if source == 0 then return end -- Console cannot get items
    local Player = exports["pirated"]:GetPlayerFromId(source)
    if Player then
        local item = args[1]
        local amount = tonumber(args[2]) or 1
        local label = args[3] or item
        Player:addItem(item, label, amount)
    end
end, false)
