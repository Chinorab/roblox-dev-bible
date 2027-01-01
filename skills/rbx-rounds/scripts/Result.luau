--!strict
-- Keys are stable identifiers, not DisplayNames.
return function(scores: {[string]: number}): (string, {string})
    local high = -math.huge
    local leaders: {string} = {}
    for id, score in scores do
        assert(math.abs(score) < math.huge, "non-finite score")
        if score > high then
            high, leaders = score, {id}
        elseif score == high then
            table.insert(leaders, id)
        end
    end
    table.sort(leaders)
    if #leaders == 0 then return "empty", leaders end
    if #leaders > 1 then return "tie", leaders end
    return "winner", leaders
end
