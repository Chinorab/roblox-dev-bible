---
name: rbx-remotes
description: "Design client-to-server RemoteEvents with validation, rate limiting and explicit rejection."
---

# Validate a network intent

> "The player should open a chest, not choose their reward."

## Workflow

1. Define the contract: the client sends only a short chest identifier. The first OnServerEvent parameter is the engine-provided Player; never accept an alternative owner from the payload.
2. Allocate a Budget per player and action, e.g. `Budget(4, 2, os.clock())`; reject when `take(os.clock())` is false. Release counters on PlayerRemoving.
3. Validate shape, length and registry membership. Check alive state, distance, permission and availability on the server. Derive the reward from server configuration.
4. Reserve the chest before any yield. Grant once, handle failure, then return confirmed state to the requester. Limit rejection messages too.

**Pitfall:** Rate limiting does not establish ownership or purchase uniqueness.

## Acceptance criteria

In a test place, have two clients open the same chest; one reward only. Test unknown key, excessive distance and six simultaneous requests: rejected requests must not change balances.

## Resources

- [Roblox · remote](https://create.roblox.com/docs/scripting/events/remote)
- [Roblox · client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [Adaptable Luau module](scripts/Budget.luau)
