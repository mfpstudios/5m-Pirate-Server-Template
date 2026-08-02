local currentOutfitIndex = 1
local isSkinSystemReady = false
local myGender = 'm'

-- Hilfsfunktion: Finde das erste Outfit, das zum Geschlecht passt
local function GetFirstOutfitForGender(gender)
    local targetModel = (gender == 'm') and "mp_m_freemode_01" or "mp_f_freemode_01"
    for i, outfit in ipairs(Config.Outfits) do
        if outfit.model == targetModel then
            return outfit, i
        end
    end
    return Config.Outfits[1], 1
end

RegisterNetEvent('pirated:playerLoaded')
AddEventHandler('pirated:playerLoaded', function(data)
    if not data.firstname then
        -- Neuer Spieler oder kein Name: Öffne NUI
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = "openCharCreator"
        })
    else
        -- Name und Geschlecht existiert
        myGender = data.gender or 'm'
        
        if data.skin then
            ApplyOutfit(data.skin)
            for i, outfit in ipairs(Config.Outfits) do
                if outfit.name == data.skin.name then
                    currentOutfitIndex = i
                    break
                end
            end
        else
            -- Hat Namen aber noch keinen Skin (Fehlerbehebung)
            local outfit, idx = GetFirstOutfitForGender(myGender)
            currentOutfitIndex = idx
            ApplyOutfit(outfit)
            TriggerServerEvent('pirate_skin:saveSkin', outfit)
        end
        isSkinSystemReady = true
    end
end)

-- NUI Callback vom Character Creator
RegisterNUICallback('registerCharacter', function(data, cb)
    SetNuiFocus(false, false)
    myGender = data.gender
    
    -- Speichere Name und Geschlecht im Server
    TriggerServerEvent('pirate_skin:registerCharacter', data.firstname, data.lastname, data.gender)
    
    -- Wende Start-Outfit für das gewählte Geschlecht an
    local outfit, idx = GetFirstOutfitForGender(myGender)
    currentOutfitIndex = idx
    ApplyOutfit(outfit)
    TriggerServerEvent('pirate_skin:saveSkin', outfit)
    
    isSkinSystemReady = true
    cb({ok = true})
end)

function ApplyOutfit(outfit)
    local hash = GetHashKey(outfit.model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do Wait(10) end
    SetPlayerModel(PlayerId(), hash)
    SetModelAsNoLongerNeeded(hash)
    
    local ped = PlayerPedId()
    
    for _, comp in ipairs(outfit.components) do
        SetPedComponentVariation(ped, comp.id, comp.drawable, comp.texture, 0)
    end
    
    for _, prop in ipairs(outfit.props) do
        if prop.drawable == -1 then
            ClearPedProp(ped, prop.id)
        else
            SetPedPropIndex(ped, prop.id, prop.drawable, prop.texture, true)
        end
    end
end

-- Command /charakter, um Name/Geschlecht nachträglich zu ändern
RegisterCommand('charakter', function()
    TriggerServerEvent('pirate_skin:requestCharData')
end, false)

RegisterNetEvent('pirate_skin:openCharEditor')
AddEventHandler('pirate_skin:openCharEditor', function(fname, lname, gen)
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "openCharCreator",
        firstname = fname,
        lastname = lname,
        gender = gen
    })
end)

-- Command /aussehen, um das Outfit zu wechseln
RegisterCommand('aussehen', function()
    if not isSkinSystemReady then return end
    
    local targetModel = (myGender == 'm') and "mp_m_freemode_01" or "mp_f_freemode_01"
    
    -- Suche das nächste Outfit mit passendem Model
    local found = false
    local startIndex = currentOutfitIndex
    
    while not found do
        currentOutfitIndex = currentOutfitIndex + 1
        if currentOutfitIndex > #Config.Outfits then
            currentOutfitIndex = 1
        end
        
        if Config.Outfits[currentOutfitIndex].model == targetModel then
            found = true
        end
        
        -- Endlosschleifen-Schutz, falls es keine Outfits für dieses Geschlecht gibt
        if currentOutfitIndex == startIndex then break end
    end
    
    local newOutfit = Config.Outfits[currentOutfitIndex]
    if newOutfit.model == targetModel then
        ApplyOutfit(newOutfit)
        TriggerServerEvent('pirate_skin:saveSkin', newOutfit)
        exports["pirated"]:ShowNotification("Outfit gewechselt zu: ~y~" .. newOutfit.name)
    end
end, false)
