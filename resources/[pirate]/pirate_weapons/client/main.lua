Citizen.CreateThread(function()
    -- Weapon Names Translation
    -- Musket
    AddTextEntry('WT_MUSKET', 'Piraten-Muskete')
    
    -- Machete / Cutlass
    AddTextEntry('WT_MACHETE', 'Piratensäbel')
    
    -- Pistol
    AddTextEntry('WT_PIST', 'Steinschlosspistole')
    AddTextEntry('WT_PIST_SNG', 'Steinschlosspistole')

    -- Weapon Damage Modifiers (Optional)
    while true do
        Citizen.Wait(1000)
        local ped = PlayerPedId()
        
        -- Buff Musket Damage
        SetWeaponDamageModifier(GetHashKey("WEAPON_MUSKET"), 1.5)
        
        -- Buff Machete Damage
        SetWeaponDamageModifier(GetHashKey("WEAPON_MACHETE"), 1.2)
    end
end)
