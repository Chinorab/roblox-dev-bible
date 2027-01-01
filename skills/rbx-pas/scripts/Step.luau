--!strict
-- LocalScript : passer une piste déjà chargée et une banque de Sound précréés sous le personnage.
return function(track: AnimationTrack, humanoid: Humanoid, bank: {[string]: Sound})
    local last = -math.huge
    return track:GetMarkerReachedSignal("Step"):Connect(function()
        local floor = humanoid.FloorMaterial
        if floor == Enum.Material.Air or humanoid.Health <= 0 or track.WeightCurrent < 0.4 then return end
        local now = os.clock()
        local clip = bank[floor.Name] or bank.Default
        if clip and now - last >= 0.08 then
            last = now
            clip.TimePosition = 0
            clip:Play()
        end
    end)
end
