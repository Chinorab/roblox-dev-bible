# Field test: the campsite across the bridge

**Mission:** A new player crosses a bridge, finds a plot and sets up a tent while a second player tries to claim the same spot. Test whether the player understands what to do and whether both clients agree with the server.

The [camp example](../examples/camp/) implements tent placement on a Baseplate. The bridge, character work, sounds and effects below are exercises to build, not features of the supplied place.

## One route, nine checks

| Situation | What to work on | What to verify |
|---|---|---|
| Spawning | [Character animation](../skills/rbx-animation/SKILL.md) and [IK](../skills/rbx-ik/SKILL.md) | After respawn, the feet stay planted, the pose plays once and the other client can see the animation. |
| Communication | [Voice chat](../skills/rbx-voice/SKILL.md) | Try the task with the microphone off. Visual placement instructions should be enough. Test voice separately with two eligible, consenting accounts. |
| Navigation | [Map blockout](../skills/rbx-map/SKILL.md) | Without a permanent arrow, can a new player spot the bridge exit and campsite? Note the first place they turn back. |
| Pitching a tent | [Placement](../skills/rbx-camp/SKILL.md) | Preview the plot and explain rejections. When two players confirm the same cell, one tent appears and the other player keeps their kit. |
| Sensitivity | [Input](../skills/rbx-input/SKILL.md) and [camera](../skills/rbx-camera/SKILL.md) | Reduce sensitivity, then restore it. Rotation should return to its original speed without changing menu scrolling. |
| Visual effects | [VFX](../skills/rbx-vfx/SKILL.md) | Play one effect on server approval and none on rejection. Repeat ten times across separate sessions. |
| Wind | [Mix](../skills/rbx-mix/SKILL.md) | Turn down wind alone. Footsteps and the confirmation cue should remain audible. |
| Footsteps | [Foot contacts](../skills/rbx-footsteps/SKILL.md) | Listen as the player walks from dirt to the wooden bridge to metal. Check for duplicate steps and midair sounds. |
| Railings | [Bridge collisions](../skills/rbx-bridge/SKILL.md) | Follow both edges, approach joins at an angle and cross down the middle. Edges should block movement while the path stays clear. |

## Run the placement race

1. In a separate test place, start two clients as described in the camp example. Stand on opposite sides of the same free cell, close enough to interact but outside its footprint.
2. Confirm almost simultaneously. Record each client’s message and count tents on the server. A green preview is not a reservation.
3. Disconnect the winner. This lab releases their cell; the other player should be able to try again. For a persistent camp, define an ownership and save policy first.
4. If the test fails, locate the first disagreement between preview, request and server state. Use [multiplayer debugging](../skills/rbx-multiplayer/SKILL.md) before changing any effects.

**Test log:** build · device · clients · steps · expected · observed · first mismatch · fix · retest.
