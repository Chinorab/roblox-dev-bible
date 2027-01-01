---
name: rbx-mix
description: "Fix overwhelming wind, tiring impacts or duplicate playback without changing unrelated audio."
---

# Separate ambience, voice and effects

> "I need to hear instructions and steps over the wind."

## Workflow

1. Create a repeatable scene with wind, footsteps, short alert and dialogue. Mute sources individually to distinguish harsh clips, duplicate playback and accumulated sources.
2. Trace the audio routes. For existing Sound objects, use separate SoundGroups. For modern graphs trace Wires from AudioPlayer to spatial emitter or output, adjusting gains with dedicated AudioFaders.
3. Reduce wind first. If dialogue is still masked, temporarily lower ambience during speech; retain player-selected gain and restore after the final line.
4. Check 3D rolloff distances. For simultaneous events cap concurrent sources instead of increasing overall volume.

**Pitfall:** Multiplying the current gain repeatedly destroys the original setting.

## Acceptance criteria

Provide before/after routing and values. With headphones and speakers test interrupted dialogue, overlapping voices and five nearby sources. State explicitly if the result was not listened to.

## Resources

- [Roblox · objects](https://create.roblox.com/docs/audio/objects)
- [Roblox · effects](https://create.roblox.com/docs/audio/effects)
- [Roblox · groups](https://create.roblox.com/docs/sound/groups)
