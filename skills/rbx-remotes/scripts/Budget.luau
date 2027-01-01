--!strict
-- Un compteur par joueur et par type de requête ; horloge serveur monotone en secondes.
return function(capacity: number, perSecond: number, start: number)
    assert(capacity >= 1 and perSecond > 0)
    local credit, last = capacity, start
    return function(now: number): boolean
        assert(now >= last)
        credit = math.min(capacity, credit + (now - last) * perSecond)
        last = now
        if credit < 1 then return false end
        credit -= 1
        return true
    end
end
