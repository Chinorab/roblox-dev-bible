--!strict
-- One counter per player and request type; monotonic server clock in seconds.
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
