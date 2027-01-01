---
name: rbx-rounds
description: "Manage round completion, ties, scoring, rematch and podium synchronization."
---

# Finish a round without duplicate winners

> "Show the correct winning team, including ties."

## Workflow

1. Build a server cycle Lobby → Playing → Results → Lobby. Number each round, set a server deadline and display remaining time using Workspace:GetServerTimeNow().
2. Serialize endings by checking round number and phase. Close score updates before yielding. Define priority for points earned at timeout.
3. Pass an ID-to-score table to Result. Map winner, tie and empty to victory, draw and canceled round. Keep display names separate from ranking keys.
4. Broadcast the frozen result, including late joiners. On rematch invalidate old timers and clean up the podium before resetting scores.

**Pitfall:** A mutable result table may change after the announcement if a player leaves.

## Acceptance criteria

Test no participants, two teams at 7, then 8 versus 7. Trigger timeout and score completion together; expect one podium and one grant.

## Resources

- [Roblox · remote](https://create.roblox.com/docs/scripting/events/remote)
- [Roblox · Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)
- [Adaptable Luau module](scripts/Result.luau)
