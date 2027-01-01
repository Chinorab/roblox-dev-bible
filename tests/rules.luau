--!strict
-- Offline execution, no Roblox services or account required.
local Cell = require("../skills/rbx-camp/scripts/Cell")
local Progress = require("../skills/rbx-pathfinding/scripts/Progress")
local Grant = require("../skills/rbx-purchases/scripts/Grant")
local Upgrade = require("../skills/rbx-data/scripts/Upgrade")
local Result = require("../skills/rbx-rounds/scripts/Result")
local Budget = require("../skills/rbx-remotes/scripts/Budget")
local Select = require("../skills/rbx-spawn/scripts/Select")
local Burst = require("../skills/rbx-vfx/scripts/Burst")
local tests = 0
local function check(value: boolean, label: string)
    assert(value, label)
    tests += 1
end

local key, x, z = Cell(2, 0, 0, 0)
check(key == "2:0" and x == 16 and z == 0, "inclusive boundary")
check(Cell(2, 1, 0, 0) == nil, "diagonal out of range")
check(Cell(-12, 0, -96, 0) == "-12:0", "negative boundary")
check(Cell(13, 0, 104, 0) == nil, "outside grid")
check(Cell(1.5, 0, 0, 0) == nil, "non-integer index")
check(Cell("1", 0, 0, 0) == nil, "non-numeric index")
check(Cell(0/0, 0, 0, 0) == nil, "NaN index")
check(Cell(-0.0, 0, 0, 0) == "0:0", "signed zero")
local stuck = Progress(0, 10, 0.5, 2)
check(not stuck(1, 9.9), "initial delay")
check(stuck(2, 10), "loop")
check(not stuck(2.1, 9.5), "recovery")
check(stuck(4.2, 9.4), "minor oscillation")
local take = Budget(2, 1, 0)
local a, b, c = take(0), take(0), take(0)
check(a and b and not c, "burst")
check(not take(0.5) and take(1), "fraction preserved")
a, b, c = take(10), take(10), take(10)
check(a and b and not c, "cap")
check(not pcall(take, 9), "reversed time")
check(Result({}) == "empty", "no participants")
local status, leaders = Result({B=2, C=1, A=2})
check(status == "tie" and table.concat(leaders) == "AB", "stable tie")
local state, winner = Result({A=-1, B=0})
check(state == "winner" and winner[1] == "B", "negative scores")
check(not pcall(Result, {A=math.huge}), "non-finite score")
local before = {version=1, gold=12, title="Star"}
local after = Upgrade(before)
check(after.coins == 12 and after.title == before.title, "migration")
check(after.gold == nil and before.gold == 12, "no mutation")
check(Upgrade(after).coins == 12, "repeat migration")
check(Upgrade(nil).coins == 0, "new profile")
check(not pcall(Upgrade, {version=3}), "future schema version")
check(not pcall(Upgrade, {version=2, coins=-1}), "invalid balance")
local empty = {coins=0, seen={} :: {[string]: boolean}}
local one = Grant(empty, "a", 7)
check(one.coins == 7 and not empty.seen.a and empty.coins == 0, "input unchanged")
check(Grant(one, "a", 7).coins == 7, "receipt replay")
check(Grant(one, "b", 7).coins == 14, "new purchase")
check(not pcall(Grant, one, "", 7), "empty receipt")
local sites = {
    {clear=true, reachable=true, exposed=true, distance=100},
    {clear=true, reachable=false, exposed=false, distance=80},
    {clear=false, reachable=true, exposed=false, distance=70},
    {clear=true, reachable=true, exposed=false, distance=30},
    {clear=true, reachable=true, exposed=false, distance=40},
}
check(Select(sites, 30) == 5, "furthest eligible site")
check(Select(sites, 41) == nil, "no safe site")
check(Select({}, 0) == nil, "no marker")
check(Burst(29, 100, false) == 18, "near")
check(Burst(30, 100, false) == 6, "far")
check(Burst(100, 100, false) == 0, "outside range")
check(Burst(1, 100, true) == 3, "reduced mode")
local remaining = 30
for _ = 1, 20 do remaining -= Burst(10, remaining, false) end
check(remaining == 0, "shared budget")
print("OK", tests, "Luau checks")
