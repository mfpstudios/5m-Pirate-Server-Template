Pirated = {}
Pirated.Players = {}

local db = {}

-- Load Database on start
Citizen.CreateThread(function()
    local dbFile = LoadResourceFile(GetCurrentResourceName(), "database.json")
    if dbFile then
        db = json.decode(dbFile) or {}
    end
end)

-- Global Save Function
function Pirated.SaveDB()
    SaveResourceFile(GetCurrentResourceName(), "database.json", json.encode(db, {indent = true}), -1)
end

function Pirated.GetDB()
    return db
end
