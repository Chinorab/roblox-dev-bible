---
name: rbx-ik
description: "Adapt R15 poses with IKControl without moving the contact point or blocking other animations."
---

# Place an R15 hand on a handle

> "The left hand floats in front of the handle while walking."

## Workflow

1. Test an R15 dummy and another body proportion; verify LeftUpperArm → LeftLowerArm → LeftHand. Prepare a target outside that chain; put an Attachment at the intended contact.
2. Create the control using `Reach(humanoid, target)`. It uses Position and targets hand center: offset the point for the palm. If rotation matters, align handle axes and use Transform with an effector offset.
3. If the elbow flips, position a consistent lateral Pole; test a reachable target before reducing SmoothTime. Gradually reduce weight when the target is unreachable.
4. On release, set Enabled to false and destroy the control. If other players should see the pose, verify the control and target exist for each observer.

**Pitfall:** Weight zero does not disable every smoothing effect; disable the control to restore the pose.

## Acceptance criteria

Record grab → walk → release → grab on two body types; exactly one LeftGrip active when grabbing and none otherwise. Check a distant witness.

## Resources

- [Roblox · inverse-kinematics](https://create.roblox.com/docs/animation/inverse-kinematics)
- [Roblox · IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl)
- [Roblox · rig-builder](https://create.roblox.com/docs/studio/rig-builder)
- [Adaptable Luau module](scripts/Reach.luau)
