---
name: rbx-multiplayer
description: "Diagnose differences between solo play, Studio server, two clients and a privately published session."
---

# Reproduce a two-client failure

> "Everything works for me, but my friend cannot see the door."

## Workflow

1. Name three observers: server S, actor A and witness B. Record version, streaming settings and initial state. Reproduce unchanged with Server & Clients and two clients.
2. On S, log the transition with round ID and increasing revision. On A and B, record reception and rendering separately; do not compare unrelated local clocks to establish ordering.
3. Join after the door opens. Provide a versioned initial snapshot followed by ordered changes, ignoring revisions older than the applied snapshot.
4. Replay with network delay and A leaving mid-transition. If only Studio works, verify place version, asset permissions and IsStudio branches without publishing.

**Pitfall:** FireAllClients does not replay past events to new players.

## Acceptance criteria

Provide S/A/B/late joiner observations for closed, open and next round. If S and A converge but B does not, distinguish missing event from unstreamed geometry.

## Resources

- [Roblox · testing-modes](https://create.roblox.com/docs/studio/testing-modes)
- [Roblox · network-simulator](https://create.roblox.com/docs/studio/network-simulator)
