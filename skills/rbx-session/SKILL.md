---
name: rbx-session
description: "Fix duplicate events, connection leaks and scripts that stop working after respawn."
---

# One subscription per character life

> "After three deaths, a click plays the same sound four times."

## Workflow

1. Separate player session, character lifetime and panel lifetime. Put persistent shortcuts in StarterPlayerScripts and avatar-specific logic in StarterCharacterScripts, not both.
2. For persistent controllers, listen to CharacterAdded and process the current Character as well. Attach idempotently by comparing the active instance.
3. Group connections, tracks and tasks by character. On CharacterRemoving for that character, disconnect, stop and release references. Ignore a late removal for a different avatar.
4. After each yield, recheck the active identity. A generation counter prevents restarting effects on an avatar already destroyed.

**Pitfall:** A LocalScript recreated with the UI on respawn must not reinstall global subscriptions.

## Acceptance criteria

Log life identifier and active subscription count. Join late and respawn five times: one click should produce one event, none on old lives.

## Resources

- [Roblox · locations](https://create.roblox.com/docs/scripting/locations)
- [Roblox · Player](https://create.roblox.com/docs/reference/engine/classes/Player)
