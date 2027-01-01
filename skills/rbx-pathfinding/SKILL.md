---
name: rbx-pathfinding
description: "Repair NPCs circling, stuck at doors or following stale paths."
---

# Get NPCs out of loops

> "My bots walk but never leave their area."

## Workflow

1. Show the navigation mesh and compare AgentRadius, AgentHeight and AgentCanJump with the level geometry. First confirm the destination is reachable with no dynamic obstacle.
2. Wrap ComputeAsync in pcall and check Path.Status. Number each request, discard stale results and follow waypoints including Jump.
3. On Path.Blocked, recalculate only for a blockage at or ahead of the next waypoint. Disconnect previous path tracking; permit a single movement controller per NPC.
4. At each new waypoint, create `Progress(os.clock(), distance, 0.5, 2)`. Sample remaining distance to that same waypoint. If the NPC stalls, try a detour. After two failed attempts, choose a different goal. Suspend during intentional pauses.
5. Stagger calculations across agents and replan on meaningful events rather than every frame.

**Pitfall:** An NPC can travel 20 studs in circles without approaching its goal; speed alone hides the defect.

## Acceptance criteria

Block a door ahead and then behind the agent. Expect a detour only in the first case. Log destination, waypoint, delay and reason when no route exists.

## Resources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · Path](https://create.roblox.com/docs/reference/engine/classes/Path)
- [Adaptable Luau module](scripts/Progress.luau)
