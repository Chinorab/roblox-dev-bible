---
name: rbx-spawn
description: "Select an unoccupied reachable spawn for players and NPCs."
---

# Distribute respawns

> "Sometimes both teams start in a dead end."

## Workflow

1. Place invisible non-colliding markers. Prevalidate overhead clearance, support and connectivity to an objective for each avatar type.
2. Remove occupied or reserved markers. For the remaining candidates, measure distance to nearest opponent and exposure from several opponents.
3. Pass observations into `Select(sites, minimum)`. Shuffle ties if necessary. With no valid candidate, briefly defer and use an audited fallback, never the first marker by default.
4. Reserve before waiting for character loading. Expire reservations and release on leave.

**Pitfall:** An enabled SpawnLocation outside this system can reintroduce a forbidden spawn.

## Acceptance criteria

Test an empty map, simultaneous respawns and a closed door. Record selection and reject reasons; no overlap or dead ends.

## Resources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · SpawnLocation](https://create.roblox.com/docs/reference/engine/classes/SpawnLocation)
- [Roblox video · 1:27](https://www.youtube.com/watch?v=fGaiAvh7Q-4&t=87s)
- [Adaptable Luau module](scripts/Select.luau)
