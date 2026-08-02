local voiceRanges = {
    { distance = 3.0, name = "Flüstern" },
    { distance = 10.0, name = "Normal" },
    { distance = 25.0, name = "Schreien" }
}
local currentRange = 2

Citizen.CreateThread(function()
    -- Initialisiere FiveM Native Audio (Mumble)
    NetworkSetVoiceActive(true)
    MumbleSetAudioInputDistance(voiceRanges[currentRange].distance)
    MumbleSetAudioOutputDistance(voiceRanges[currentRange].distance)
    NetworkSetTalkerProximity(voiceRanges[currentRange].distance)
    
    -- Nutze den Standard Voice Channel
    MumbleClearVoiceTarget(2)
    MumbleSetVoiceTarget(2)
    
    -- Damit es 3D ist, schalten wir 2D Voice ab
    -- (Standardmäßig ist Mumble in FiveM auf 3D, solange man nicht im selben Channel "force" spricht)

    while true do
        Citizen.Wait(0)
        
        -- Z (bzw. Y auf deutschem Keyboard) zum Wechseln der Voice Range
        if IsControlJustPressed(0, 20) then -- 20 ist 'Z' Multipolayer Info
            currentRange = currentRange + 1
            if currentRange > #voiceRanges then
                currentRange = 1
            end
            
            local range = voiceRanges[currentRange]
            NetworkSetTalkerProximity(range.distance)
            MumbleSetAudioInputDistance(range.distance)
            MumbleSetAudioOutputDistance(range.distance)
            
            exports["pirated"]:ShowNotification("Stimme: ~y~" .. range.name)
        end
        
        -- Optisches Feedback, wenn man selbst spricht
        if NetworkIsPlayerTalking(PlayerId()) then
            SetTextFont(0)
            SetTextProportional(1)
            SetTextScale(0.3, 0.3)
            SetTextColour(243, 202, 32, 255)
            SetTextDropShadow(0, 0, 0, 0, 255)
            SetTextEdge(1, 0, 0, 0, 255)
            SetTextOutline()
            BeginTextCommandDisplayText("STRING")
            AddTextComponentSubstringPlayerName("🗣 Du sprichst (" .. voiceRanges[currentRange].name .. ")")
            EndTextCommandDisplayText(0.45, 0.95)
        end
    end
end)
