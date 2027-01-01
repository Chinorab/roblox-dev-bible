--!strict
-- Palier sans coût si l'effet est hors budget. Valeurs à mesurer sur les appareils cibles.
return function(distance: number, remaining: number, reduced: boolean): number
    if not (distance >= 0 and remaining >= 1) or distance >= 100 then return 0 end
    local count = if distance < 30 then 18 else 6
    return math.min(count, math.floor(remaining), if reduced then 3 else count)
end
