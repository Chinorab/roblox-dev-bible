---
name: rbx-bridge
description: "Repair guardrail collisions, distinguish visuals from physics volumes and preserve NPC passage."
---

# Seal collision gaps on bridges

> "Players cross railings but hit an invisible edge."

## Workflow

1. Inspect both ends, the joints and the underside. Visualize collision and navigation. Separate decorative pieces, deck and physical boundaries.
2. On fixed bridges, align simple anchored blocks along the rails; test visibly before hiding. On moving bridges attach them to the assembly without anchoring it.
3. Check CanCollide and the group matrix for avatars and NPCs. Disable only redundant decorative collision. Use raycast filters if solid volumes should be ignored by particular queries.
4. Keep openings and clearance compatible with agent radius. Fix the protruding joint instead of sealing the entire bridge with a wall.

**Pitfall:** CanTouch controls contact events, not physical obstruction.

## Acceptance criteria

Walk and run diagonally into every joint, jump near ends and send an NPC both ways. Provide an overhead view with volumes still visible.

## Resources

- [Roblox · collisions](https://create.roblox.com/docs/workspace/collisions)
- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
