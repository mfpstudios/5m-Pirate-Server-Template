RegisterNetEvent('pirate_treasure:foundTreasure')
AddEventHandler('pirate_treasure:foundTreasure', function()
    local src = source
    local Player = exports["pirated"]:GetPlayerFromId(src)
    
    if Player then
        local goldReward = math.random(50, 250)
        Player:addGold(goldReward)
        
        -- 30% chance for a bottle of rum
        if math.random(1, 100) <= 30 then
            Player:addItem("rum", "Flasche Rum", 1)
        end
        
        Player:showNotification("~y~Schatz gefunden! Du hast " .. goldReward .. " Goldmünzen erbeutet.")
    end
end)
