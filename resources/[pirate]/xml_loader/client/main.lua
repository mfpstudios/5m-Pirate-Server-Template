-- Dies ist ein extrem einfacher XML Parser für Menyoo/MapEditor Maps.
-- ACHTUNG: Das dynamische Spawnen von hunderten Objekten über Lua kann zu starken Lags führen!
-- Besser: Konvertiere .xml Maps mit dem Tool "ME2YM" in das native .ymap Format.

Citizen.CreateThread(function()
    local mapsToLoad = {
        "Deadis.xml",
        "vulcano.xml",
        "SimpleFx.xml",
        "bigbadaboom.xml"
    }
    
    local totalSpawned = 0
    
    for _, mapName in ipairs(mapsToLoad) do
        local xmlData = LoadResourceFile(GetCurrentResourceName(), "maps/" .. mapName)
        
        if not xmlData then
            print("[XML-Loader] Map nicht gefunden: maps/" .. mapName)
        else
            print("[XML-Loader] Lade Map: " .. mapName)
            local spawnedObjects = 0
    
    -- Wir durchsuchen das XML nach <Item> oder <MapObject> Blöcken
    for itemBlock in string.gmatch(xmlData, "<MapObject.-</MapObject>") do
        if not itemBlock then break end
        
        -- Extrahiere ModelHash (Hex oder Name)
        local modelHashStr = string.match(itemBlock, "<Hash>(.-)</Hash>")
        if not modelHashStr then
            modelHashStr = string.match(itemBlock, "<ModelHash>(.-)</ModelHash>")
        end
        
        -- Extrahiere X, Y, Z aus <Position ... /> oder <Position><X>..</X>...</Position>
        local px, py, pz = string.match(itemBlock, "<Position x=\"([%d.-]+)\" y=\"([%d.-]+)\" z=\"([%d.-]+)\"")
        if not px then
            local posBlock = string.match(itemBlock, "<Position>(.-)</Position>")
            if posBlock then
                px = string.match(posBlock, "<X>([%d.-]+E?[%d.-]*)</X>")
                py = string.match(posBlock, "<Y>([%d.-]+E?[%d.-]*)</Y>")
                pz = string.match(posBlock, "<Z>([%d.-]+E?[%d.-]*)</Z>")
            end
        end
        
        -- Extrahiere Rotation
        local rx, ry, rz = string.match(itemBlock, "<Rotation x=\"([%d.-]+)\" y=\"([%d.-]+)\" z=\"([%d.-]+)\"")
        if not rx then
            local rotBlock = string.match(itemBlock, "<Rotation>(.-)</Rotation>")
            if rotBlock then
                rx = string.match(rotBlock, "<X>([%d.-]+E?[%d.-]*)</X>")
                ry = string.match(rotBlock, "<Y>([%d.-]+E?[%d.-]*)</Y>")
                rz = string.match(rotBlock, "<Z>([%d.-]+E?[%d.-]*)</Z>")
            end
        end
        
        if modelHashStr and px and py and pz then
            local hash = tonumber(modelHashStr) or GetHashKey(modelHashStr)
            px, py, pz = tonumber(px), tonumber(py), tonumber(pz)
            rx, ry, rz = tonumber(rx) or 0.0, tonumber(ry) or 0.0, tonumber(rz) or 0.0
            
            RequestModel(hash)
            local timeout = 0
            while not HasModelLoaded(hash) and timeout < 50 do
                Citizen.Wait(10)
                timeout = timeout + 1
            end
            
            if HasModelLoaded(hash) then
                local obj = CreateObjectNoOffset(hash, px, py, pz, false, false, false)
                SetEntityRotation(obj, rx, ry, rz, 2, true)
                FreezeEntityPosition(obj, true)
                SetModelAsNoLongerNeeded(hash)
                spawnedObjects = spawnedObjects + 1
            end
        end
        
        -- Kurze Pause, um den Client nicht abstürzen zu lassen (Lade-Ruckler vermeiden)
        Citizen.Wait(5)
    end
    
    print("[XML-Loader] Map " .. mapName .. " geladen! (" .. spawnedObjects .. " Objekte)")
    totalSpawned = totalSpawned + spawnedObjects
    end -- end of if not xmlData
    end -- end of for loop
    
    print("[XML-Loader] Alle Maps geladen! Insgesamt " .. totalSpawned .. " Objekte gespawnt.")
end)
