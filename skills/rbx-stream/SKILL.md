---
name: rbx-stream
description: "Adapt interactions and UI to StreamingEnabled and instances unloading and reappearing on the client."
---

# Handle streamed worlds

> "Returning to the village, I cannot open some doors."

## Workflow

1. Check StreamingEnabled in Studio. Tag doors on the server with stable interaction IDs. Open/closed state remains server-owned.
2. On the client, connect CollectionService added and removed signals, then process GetTagged. Attach idempotently; wait for dependencies with timeout and recheck presence.
3. When leaving a zone, remove local UI and connections without forgetting game state. Rebuild view on return from latest confirmed state.
4. If a model requires all parts together, evaluate Atomic streaming for that group alone. Do not retain the entire village to hide synchronization bugs.

**Pitfall:** A locally disappearing instance does not mean the server destroyed it.

## Acceptance criteria

Move A until unload is confirmed; B opens door. On A's return, correct pose and one interaction should appear. Repeat three times.

## Resources

- [Roblox · streaming](https://create.roblox.com/docs/workspace/streaming)
- [Roblox · techniques](https://create.roblox.com/docs/workspace/streaming/techniques)
- [Roblox · CollectionService](https://create.roblox.com/docs/reference/engine/classes/CollectionService)
