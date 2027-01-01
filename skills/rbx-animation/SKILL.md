---
name: rbx-animation
description: "Fix animations visible only locally, overwritten poses or missing NPC tracks."
---

# Replicate character animation

> "My avatar waves but other players cannot see it."

## Workflow

1. Check the rig, ownership and animation permissions. Find the Animator under a Humanoid or AnimationController; it must originate on the server and replicate for shared playback.
2. For a player character, use the existing Animator from that player's client. For shared NPCs, load and play on the server. Ensure the rig is in Workspace when loading.
3. Load each track once per Animator. Set the track priority for the joints it controls; remove unnecessary leg keyframes if the gesture freezes locomotion instead of raising priority further.
4. Handle interruption, stopping and replacement. Disconnect marker listeners and clear the old Animator cache. Gameplay effects remain server-validated.

**Pitfall:** An Animator created only in a LocalScript can appear to work in solo testing.

## Acceptance criteria

Compare A, B and NPC during movement, interrupted gesture and respawn. Inspect active tracks; one action creates one gesture, not a growing stack of tracks.

## Resources

- [Roblox · using](https://create.roblox.com/docs/animation/using)
- [Roblox · events](https://create.roblox.com/docs/animation/events)
- [Roblox · Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)
