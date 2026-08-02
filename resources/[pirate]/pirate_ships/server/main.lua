local shipCost = 50

RegisterCommand("spawnship", function(source, args, rawCommand)
    local src = source
    local Player = exports["pirated"]:GetPlayerFromId(src)
    if not Player then return end
    
    local model = args[1] or "dinghy" -- Default to dinghy
    
    -- Check if player has enough gold
    if Player:removeGold(shipCost) then
        TriggerClientEvent("pirate_ships:spawnBoat", src, model)
        Player:showNotification("~g~Schiff '" .. model .. "' für " .. shipCost .. " Goldmünzen gekauft!")
    else
        -- removeGold already sends a notification if they don't have enough
    end
end, false)
