--!strict
-- Exécution locale, aucun service Roblox ni compte requis.
local Cell = require("../skills/rbx-camp/scripts/Cell")
local Progress = require("../skills/rbx-chemins/scripts/Progress")
local Grant = require("../skills/rbx-boutique/scripts/Grant")
local Upgrade = require("../skills/rbx-donnees/scripts/Upgrade")
local Result = require("../skills/rbx-manches/scripts/Result")
local Budget = require("../skills/rbx-remotes/scripts/Budget")
local Select = require("../skills/rbx-spawn/scripts/Select")
local Burst = require("../skills/rbx-vfx/scripts/Burst")
local tests = 0
local function check(value: boolean, label: string)
    assert(value, label)
    tests += 1
end

local key, x, z = Cell(2, 0, 0, 0)
check(key == "2:0" and x == 16 and z == 0, "borne incluse")
check(Cell(2, 1, 0, 0) == nil, "diagonale trop loin")
check(Cell(-12, 0, -96, 0) == "-12:0", "bord négatif")
check(Cell(13, 0, 104, 0) == nil, "hors grille")
check(Cell(1.5, 0, 0, 0) == nil, "indice non entier")
check(Cell("1", 0, 0, 0) == nil, "indice non numérique")
check(Cell(0/0, 0, 0, 0) == nil, "indice NaN")
check(Cell(-0.0, 0, 0, 0) == "0:0", "zéro signé")
local stuck = Progress(0, 10, 0.5, 2)
check(not stuck(1, 9.9), "délai initial")
check(stuck(2, 10), "boucle")
check(not stuck(2.1, 9.5), "reprise")
check(stuck(4.2, 9.4), "micro oscillation")
local take = Budget(2, 1, 0)
local a, b, c = take(0), take(0), take(0)
check(a and b and not c, "rafale")
check(not take(0.5) and take(1), "fraction conservée")
a, b, c = take(10), take(10), take(10)
check(a and b and not c, "plafond")
check(not pcall(take, 9), "temps inversé")
check(Result({}) == "empty", "zéro participant")
local status, leaders = Result({B=2, C=1, A=2})
check(status == "tie" and table.concat(leaders) == "AB", "ex aequo stable")
local state, winner = Result({A=-1, B=0})
check(state == "winner" and winner[1] == "B", "scores négatifs")
check(not pcall(Result, {A=math.huge}), "score non fini")
local before = {version=1, gold=12, title="Étoile"}
local after = Upgrade(before)
check(after.coins == 12 and after.title == before.title, "migration")
check(after.gold == nil and before.gold == 12, "sans mutation")
check(Upgrade(after).coins == 12, "migration répétée")
check(Upgrade(nil).coins == 0, "profil neuf")
check(not pcall(Upgrade, {version=3}), "version future")
check(not pcall(Upgrade, {version=2, coins=-1}), "solde invalide")
local empty = {coins=0, seen={} :: {[string]: boolean}}
local one = Grant(empty, "a", 7)
check(one.coins == 7 and not empty.seen.a and empty.coins == 0, "entrée intacte")
check(Grant(one, "a", 7).coins == 7, "reçu rejoué")
check(Grant(one, "b", 7).coins == 14, "nouvel achat")
check(not pcall(Grant, one, "", 7), "reçu vide")
local sites = {
    {clear=true, reachable=true, exposed=true, distance=100},
    {clear=true, reachable=false, exposed=false, distance=80},
    {clear=false, reachable=true, exposed=false, distance=70},
    {clear=true, reachable=true, exposed=false, distance=30},
    {clear=true, reachable=true, exposed=false, distance=40},
}
check(Select(sites, 30) == 5, "point admissible le plus distant")
check(Select(sites, 41) == nil, "aucun point sûr")
check(Select({}, 0) == nil, "aucun repère")
check(Burst(29, 100, false) == 18, "près")
check(Burst(30, 100, false) == 6, "loin")
check(Burst(100, 100, false) == 0, "hors zone")
check(Burst(1, 100, true) == 3, "réduction")
local remaining = 30
for _ = 1, 20 do remaining -= Burst(10, remaining, false) end
check(remaining == 0, "budget partagé")
print("OK", tests, "contrôles Luau")
