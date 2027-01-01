--!strict
-- Demo schema; never interpret a failed network read as an absent profile.
return function(old: any): {[string]: any}
    if old == nil then return {version = 2, coins = 0} end
    assert(type(old) == "table" and (old.version == 1 or old.version == 2), "unknown schema version")
    local nextValue = table.clone(old)
    local coins = if old.version == 1 then old.gold else old.coins
    assert(type(coins) == "number" and coins >= 0 and coins % 1 == 0, "invalid balance")
    nextValue.coins, nextValue.version = coins, 2
    nextValue.gold = nil
    return nextValue
end
