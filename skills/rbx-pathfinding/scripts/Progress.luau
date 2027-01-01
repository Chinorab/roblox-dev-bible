--!strict
-- Measure distance to the same waypoint, not step count.
return function(start: number, distance: number, epsilon: number, timeout: number)
    assert(epsilon > 0 and timeout > 0)
    local best, since = distance, start
    return function(now: number, remaining: number): boolean
        if best - remaining >= epsilon then
            best, since = remaining, now
        end
        return now - since >= timeout
    end
end
