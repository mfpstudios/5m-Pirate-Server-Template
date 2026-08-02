local Crews = {} -- Store crews in memory for now
local Invites = {}

RegisterCommand("crew", function(source, args, rawCommand)
    local Player = exports["pirated"]:GetPlayerFromId(source)
    if not Player then return end
    
    local action = args[1]
    
    if action == "create" then
        local crewName = args[2]
        if not crewName then
            Player:showNotification("~r~Nutzung: /crew create [Name]")
            return
        end
        
        -- Check if player already in a crew
        for name, members in pairs(Crews) do
            for _, identifier in ipairs(members) do
                if identifier == Player.identifier then
                    Player:showNotification("~r~Du bist bereits in einer Crew!")
                    return
                end
            end
        end
        
        Crews[crewName] = {Player.identifier}
        Player:showNotification("~g~Crew '" .. crewName .. "' gegründet!")
        
    elseif action == "invite" then
        local targetId = tonumber(args[2])
        if not targetId then
            Player:showNotification("~r~Nutzung: /crew invite [SpielerID]")
            return
        end
        
        -- Find player's crew
        local myCrew = nil
        for name, members in pairs(Crews) do
            for _, identifier in ipairs(members) do
                if identifier == Player.identifier then
                    myCrew = name
                    break
                end
            end
        end
        
        if not myCrew then
            Player:showNotification("~r~Du bist in keiner Crew!")
            return
        end
        
        local TargetPlayer = exports["pirated"]:GetPlayerFromId(targetId)
        if TargetPlayer then
            Invites[TargetPlayer.identifier] = myCrew
            Player:showNotification("~y~Spieler eingeladen.")
            TargetPlayer:showNotification("~y~Du wurdest in die Crew '" .. myCrew .. "' eingeladen. Tippe /crew join")
        else
            Player:showNotification("~r~Spieler nicht gefunden.")
        end
        
    elseif action == "join" then
        local inviteCrew = Invites[Player.identifier]
        if inviteCrew and Crews[inviteCrew] then
            table.insert(Crews[inviteCrew], Player.identifier)
            Player:showNotification("~g~Du bist der Crew '" .. inviteCrew .. "' beigetreten!")
            Invites[Player.identifier] = nil
        else
            Player:showNotification("~r~Du hast keine ausstehenden Einladungen.")
        end
        
    elseif action == "leave" then
        for name, members in pairs(Crews) do
            for i, identifier in ipairs(members) do
                if identifier == Player.identifier then
                    table.remove(members, i)
                    Player:showNotification("~y~Du hast die Crew verlassen.")
                    
                    if #members == 0 then
                        Crews[name] = nil
                    end
                    return
                end
            end
        end
        Player:showNotification("~r~Du bist in keiner Crew!")
    else
        Player:showNotification("~y~Befehle: /crew [create/invite/join/leave]")
    end
end, false)
