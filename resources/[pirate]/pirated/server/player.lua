-- Player Class Definition
function Pirated.CreatePlayer(src, identifier)
    local db = Pirated.GetDB()
    
    if not db[identifier] then
        db[identifier] = {
            gold = 100,
            skin = nil,
            firstname = nil,
            lastname = nil,
            gender = nil,
            inventory = {}
        }
        Pirated.SaveDB()
    end
    
    local Player = {
        source = src,
        identifier = identifier,
        gold = db[identifier].gold,
        skin = db[identifier].skin,
        firstname = db[identifier].firstname,
        lastname = db[identifier].lastname,
        gender = db[identifier].gender,
        inventory = db[identifier].inventory or {},
        
        setCharacter = function(self, fname, lname, gen)
            self.firstname = fname
            self.lastname = lname
            self.gender = gen
            db[self.identifier].firstname = self.firstname
            db[self.identifier].lastname = self.lastname
            db[self.identifier].gender = self.gender
            Pirated.SaveDB()
        end,
        
        addItem = function(self, name, label, amount)
            local found = false
            for i, item in ipairs(self.inventory) do
                if item.name == name then
                    item.amount = item.amount + amount
                    found = true
                    break
                end
            end
            
            if not found then
                table.insert(self.inventory, {name = name, label = label, amount = amount})
            end
            
            db[self.identifier].inventory = self.inventory
            Pirated.SaveDB()
            TriggerClientEvent("pirated:showNotification", self.source, "~g~+ " .. amount .. "x " .. label)
            TriggerClientEvent("pirated:updateInventory", self.source, self.inventory)
        end,
        
        removeItem = function(self, name, amount)
            for i, item in ipairs(self.inventory) do
                if item.name == name then
                    if item.amount >= amount then
                        item.amount = item.amount - amount
                        if item.amount <= 0 then
                            table.remove(self.inventory, i)
                        end
                        db[self.identifier].inventory = self.inventory
                        Pirated.SaveDB()
                        TriggerClientEvent("pirated:showNotification", self.source, "~r~- " .. amount .. "x " .. item.label)
                        TriggerClientEvent("pirated:updateInventory", self.source, self.inventory)
                        return true
                    else
                        return false
                    end
                end
            end
            return false
        end,
        
        getInventory = function(self)
            return self.inventory
        end,
        
        setSkin = function(self, skinData)
            self.skin = skinData
            db[self.identifier].skin = self.skin
            Pirated.SaveDB()
        end,
        
        getSkin = function(self)
            return self.skin
        end,
        
        addGold = function(self, amount)
            self.gold = self.gold + amount
            db[self.identifier].gold = self.gold
            Pirated.SaveDB()
            TriggerClientEvent("pirated:showNotification", self.source, "~y~+" .. amount .. " Goldmünzen")
        end,
        
        removeGold = function(self, amount)
            if self.gold >= amount then
                self.gold = self.gold - amount
                db[self.identifier].gold = self.gold
                Pirated.SaveDB()
                TriggerClientEvent("pirated:showNotification", self.source, "~r~-" .. amount .. " Goldmünzen")
                return true
            end
            TriggerClientEvent("pirated:showNotification", self.source, "~r~Nicht genug Goldmünzen!")
            return false
        end,
        
        getGold = function(self)
            return self.gold
        end,
        
        showNotification = function(self, msg)
            TriggerClientEvent("pirated:showNotification", self.source, msg)
        end
    }
    
    Pirated.Players[src] = Player
    return Player
end

function Pirated.GetPlayerFromId(source)
    return Pirated.Players[source]
end
exports("GetPlayerFromId", Pirated.GetPlayerFromId)
