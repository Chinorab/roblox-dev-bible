--!strict
-- Return index or nil when server must defer spawning.
type Site = {clear: boolean, reachable: boolean, exposed: boolean, distance: number}
return function(sites: {Site}, minimum: number): number?
    local selected: number? = nil
    local best = -math.huge
    for i, site in sites do
        if site.clear and site.reachable and not site.exposed
            and site.distance >= minimum and site.distance > best then
            best, selected = site.distance, i
        end
    end
    return selected
end
