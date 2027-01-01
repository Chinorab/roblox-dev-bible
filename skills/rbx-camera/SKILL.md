---
name: rbx-camera
description: "Build lobby or transition cameras and restore control after interruption, respawn or view switching."
---

# Return camera to the current avatar

> "When leaving lobby the camera remains on the mannequin."

## Workflow

1. On the client, designate one active controller. Preserve CameraType, CameraSubject, FieldOfView and changed mouse settings; number transition requests.
2. For controlled shots, choose Scriptable and calculate CFrame and Focus. Interpolate by elapsed time, e.g. `1 - math.exp(-8 * dt)`, rather than using a fixed fraction per frame.
3. On close, death or CurrentCamera replacement, remove the render callback and cancel interpolation owned by that transition. Ignore stale completion callbacks.
4. Restore the previous subject if it still exists. Otherwise wait for the current Humanoid with a timeout and recheck camera ownership before restoring control.

**Pitfall:** A saved CameraSubject may reference a destroyed avatar from the previous life.

## Acceptance criteria

Switch lobby/game ten times including death mid-fade. Compare 30 versus 60 FPS: similar timing, no stale bindings, FOV restored.

## Resources

- [Roblox · camera](https://create.roblox.com/docs/workspace/camera)
- [Roblox · Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)
