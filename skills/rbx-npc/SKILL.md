---
name: rbx-npc
description: "Create patrol, observation, search and return states without oscillating between targets."
---

# Give an NPC a state machine

> "The guard keeps switching directions when two players pass."

## Workflow

1. Define Patrol, Observe, Search and Return. Separate entry, update and exit. Only one state sends movement commands.
2. On the server, choose an eligible visible player. Scan at a bounded frequency staggered across NPCs. Retain the target until sustained loss or a significant advantage of another.
3. When occluded, remember only the last observed position. Inspect it for a finite period and return to patrol if nothing reappears.
4. When changing state, invalidate its old tasks, disconnect its route and record a short transition reason.

**Pitfall:** Re-running entry on every tick resets the search delay and prevents returning.

## Acceptance criteria

Have players cross, occlude the target and then disconnect it. The NPC should return to patrol without tracking an unknown position or issuing concurrent movement orders.

## Resources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox video · 1:14](https://www.youtube.com/watch?v=nlVpAZEkxgo&t=74s)
