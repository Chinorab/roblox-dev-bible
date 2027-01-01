---
name: rbx-camp
description: "Guide tent placement with a local preview, ground grid and server-side collision arbitration."
---

# Place a tent in multiplayer

> "Show where to pitch the tent and why placement is rejected."

## Workflow

1. In StarterPlayerScripts, project the cursor onto the ground using Workspace:Raycast, excluding the avatar and preview. Show a non-colliding, non-queryable ghost and a clear status: too far, too steep, occupied or ready. Offer Confirm and Cancel.
2. For the flat prototype, snap X and Z to 8-stud cells. Send only two integer indices. The server rate-limits requests, verifies that the character is alive, checks the plot and inventory, then calls `Cell(i, j, root.Position.X, root.Position.Z)`.
3. Probe the ground at the center and four corners of the returned cell. Reject holes, forbidden floors, excessive elevation changes and out-of-range 3D distance. Derive the pivot and volume from the server model, never from the preview.
4. Check the volume with GetPartBoundsInBox and OverlapParams, excluding the supporting surface. Reserve every covered cell without yielding between check and write. Consume one kit and place the server model. On failure, return the kit and release the reservations.
5. Return the decision, remove the preview on acceptance or cancellation, and make the rejection reason visible. Release cells on server-side dismantling.

**Pitfall:** Cell validates only XZ; its result is not final permission.

## Acceptance criteria

Two players confirm the same cell: exactly one tent and one kit consumed. Repeat at a bridge edge, above a second platform and with neighboring cells whose canopies overlap.

## Resources

- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · WorldRoot](https://create.roblox.com/docs/reference/engine/classes/WorldRoot)
- [Roblox · client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [Adaptable Luau module](scripts/Cell.luau)
