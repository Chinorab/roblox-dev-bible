---
name: rbx-footsteps
description: "Synchronize footsteps with animation markers and the material actually contacted."
---

# Make footsteps match the ground

> "I want a different sound on stone starting with the very first step."

## Workflow

1. Inspect the character’s audio controller. Isolate the default running loop and active locomotion track without muting unrelated sounds.
2. In the animation editor, add a Step marker at every foot contact on each relevant track. Confirm the game loads the revision with those markers.
3. For legacy Sound, prepare authorized Wood, Concrete and Default clips under an Attachment. Load Step once and retain the connection returned by `Step(track, humanoid, bank)`; bank is a dictionary, not a Folder.
4. During a walk-to-run transition, listen only to the dominant track. Disconnect the previous one and clean up on respawn. For narrow surfaces use a short ray beneath the marked foot instead of FloorMaterial, excluding the avatar.
5. The module plays locally. For other avatars, install a listener per audible character on each client. In a modern AudioPlayer graph, replace the playback component only and check 3D routing.

**Pitfall:** The debounce belongs to one track and does not suppress an independent sound loop.

## Acceptance criteria

Walk on wood, concrete and unknown surface; expect three timbres including fallback. Jump and change pace: no airborne steps or duplicates. Test what a remote listener hears.

## Resources

- [Roblox · events](https://create.roblox.com/docs/animation/events)
- [Roblox · objects](https://create.roblox.com/docs/sound/objects)
- [Roblox · objects](https://create.roblox.com/docs/audio/objects)
- [Roblox · Humanoid](https://create.roblox.com/docs/reference/engine/classes/Humanoid)
- [Roblox video · 0:00](https://www.youtube.com/watch?v=B3bZHRfnwdo&t=0s)
- [Adaptable Luau module](scripts/Step.luau)
