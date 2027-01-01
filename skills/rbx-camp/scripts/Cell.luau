--!strict
-- Grille horizontale centrée sur (0,0). L'appelant fournit une hauteur de sol fiable.
local function index(n: unknown): boolean
    return type(n) == "number" and n >= -12 and n <= 12 and n % 1 == 0
end
return function(i: any, j: any, px: number, pz: number): (string?, number?, number?)
    if not index(i) or not index(j) then return nil, nil, nil end
    local x, z = i * 8, j * 8
    if not ((x - px)^2 + (z - pz)^2 <= 16^2) then return nil, nil, nil end
    return ("%d:%d"):format(i, j), x, z
end
