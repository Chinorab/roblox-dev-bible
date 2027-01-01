# Video workshops

Each timestamp links to a passage reviewed through captions. Timing may be off by a few seconds. These exercises are proposals, not measured results. Check feature availability in your Studio version.

## 01 · One footfall, one sound

[How to make natural sounds on Roblox · 1:27](https://www.youtube.com/watch?v=B3bZHRfnwdo&t=87s)  ·  [Skill: footsteps](../skills/rbx-footsteps/SKILL.md)  ·  [API AnimationTrack](https://create.roblox.com/docs/reference/engine/classes/AnimationTrack)

Trigger audio when the foot lands, not on a fixed timer. If you cannot edit the animation, keep a table of contact times for each track.

**Try it in Studio.** Walk from wood to metal to snow, then jump. Listen for three distinct surfaces, silence in the air and no duplicate step on landing.

## 02 · Plant R15 feet with IK

[How to Make A Simple R15 Rig with IK Legs In Blender · 9:31](https://www.youtube.com/watch?v=N7n1xb3ucGU&t=571s)  ·  [Skill: ik](../skills/rbx-ik/SKILL.md)  ·  [API IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl)

In Blender, use separate controls for foot position and knee direction. Keep control bones out of the exported joint hierarchy.

**Try it in Studio.** Move the hips above two planted feet. Reimport the animation and check that neither knee flips.

## 03 · Hide the edge of a looping world

[How to create infinite worlds on Roblox · 3:31](https://www.youtube.com/watch?v=QYpRCc1zBlI&t=211s)  ·  [Skill: stream](../skills/rbx-stream/SKILL.md)  ·  [API PVInstance](https://create.roblox.com/docs/reference/engine/classes/PVInstance)

Wrap a finite area by carrying the distance past one boundary over to the opposite side. Preserve orientation and velocity.

**Try it in Studio.** Cross the seam diagonally, then backwards. Check trails, camera continuity and what another player sees.

## 04 · Compose a 2.5D scene

[How to make a 2.5D game on Roblox · 5:02](https://www.youtube.com/watch?v=FsLTH64iWPw&t=302s)  ·  [Skill: camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Separate the playable plane from decorative layers. Convey depth through focus, contrast and relative motion.

**Try it in Studio.** Cross behind a foreground element at two aspect ratios. The character should stay readable and the scenery should not block movement.

## 05 · Test the Blender round trip

[Useful Plugins and Tools for Roblox Animations in Blender · 7:28](https://www.youtube.com/watch?v=kM1bDKESdvM&t=448s)  ·  [Skill: import](../skills/rbx-import/SKILL.md)  ·  [API Accessory](https://create.roblox.com/docs/reference/engine/classes/Accessory)

Start with a bare rig before moving a complete character between tools. Test accessories separately.

**Try it in Studio.** Import the same avatar with and without a single accessory. Find the first stage where its orientation changes.

## 06 · Build a cooperative interaction

[Roblox made a friendslop template · 8:32](https://www.youtube.com/watch?v=2XP882xARSQ&t=512s)  ·  [Skill: camp](../skills/rbx-camp/SKILL.md)  ·  [API BindableEvent](https://create.roblox.com/docs/reference/engine/classes/BindableEvent)

Keep the trigger, the mechanism and its visible effect separate. The same input can then operate a door or a lamp.

**Try it in Studio.** Have two players activate a switch almost simultaneously. Only one transition should occur, with the same result on both screens.

## 07 · Export motion, not constraints

[How to Start Making Roblox Animations in Blender · 3:06](https://www.youtube.com/watch?v=4BDNkXHGBG0&t=186s)  ·  [Skill: animation](../skills/rbx-animation/SKILL.md)  ·  [API Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)

Bake the final poses onto exportable joints before removing the controls from a working copy of the rig.

**Try it in Studio.** Disable constraints on the baked copy. Compare foot contacts at the same keyframes before and after import.

## 08 · Keep rain outside

[How to add rain to Roblox games · 6:48](https://www.youtube.com/watch?v=awH9TlwM6d4&t=408s)  ·  [Skill: rain](../skills/rbx-rain/SKILL.md)  ·  [API ParticleEmitter](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter)

Account for rain direction when calculating clearance under a roof. Place splashes at the surface the drops hit.

**Try it in Studio.** Walk under an awning and back out. Check the edges in a crosswind and look for stray indoor droplets.

## 09 · Build with parameters

[How Procedural Models work on Roblox · 11:56](https://www.youtube.com/watch?v=gu1iPJmyMgA&t=716s)  ·  [Skill: import](../skills/rbx-import/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Keep dimensions and repetition counts editable instead of manually correcting each copy of a shape.

**Try it in Studio.** Change the width of three variants. Check seams and collision geometry on all three.

## 10 · Preserve avatar joints

[Set up joints for the new advanced Avatars on Roblox · 7:14](https://www.youtube.com/watch?v=nmJtH4a5xPQ&t=434s)  ·  [Skill: ik](../skills/rbx-ik/SKILL.md)  ·  [API Bone](https://create.roblox.com/docs/reference/engine/classes/Bone)

Check the hierarchy and active object before joining meshes in Blender. Joining in the wrong order can strip facial animation data.

**Try it in Studio.** Compare a clavicle rotation and one facial expression before and after exporting a test character.

## 11 · Separate simulation from presentation

[How to start using Server Authority on Roblox · 1:32](https://www.youtube.com/watch?v=-DJy_CfK2Vk&t=92s)  ·  [Skill: multiplayer](../skills/rbx-multiplayer/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

In an experience that supports server authority, keep fuel consumption separate from the gauge and visual effects. Check feature availability in Studio first.

**Try it in Studio.** Run out of fuel under simulated latency. The effect should stop when the simulation says so, without replaying on every correction.

## 12 · Build a top-down camera

[How to make a top down camera system (MOBAs, RTS) on Roblox · 5:17](https://www.youtube.com/watch?v=qx7T7EDPqPA&t=317s)  ·  [Skill: camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Give the camera an explicit activation, rotation and release cycle. Bind touch buttons and keyboard shortcuts to the same action.

**Try it in Studio.** Enter tactical mode twice, rotate, then leave. No tactical control should affect the restored camera.

## 13 · Make dialogue easy to edit

[How to build a simple dialog system on Roblox · 4:34](https://www.youtube.com/watch?v=oemMqSgj7pw&t=274s)  ·  [Skill: dialogue](../skills/rbx-dialogue/SKILL.md)  ·  [API TextLabel](https://create.roblox.com/docs/reference/engine/classes/TextLabel)

Separate dialogue content, typing speed and animation. A reading preference should not change the conversation itself.

**Try it in Studio.** Speed up a line and close the dialogue halfway through. The old text must not resume when you reopen it.

## 14 · Handle network corrections

[How Server Authority works on Roblox · 10:56](https://www.youtube.com/watch?v=hb14MxhZiOU&t=656s)  ·  [Skill: multiplayer](../skills/rbx-multiplayer/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

Separate immediate local feedback from the authoritative outcome. A predicted movement can be corrected without awarding its reward twice.

**Try it in Studio.** Perform the same action with two clients under latency. Watch their positions diverge and converge.

## 15 · Reimport a door without breaking it

[How to not hate editing your 3D models on Roblox · 2:32](https://www.youtube.com/watch?v=uElRpN1ZQ-4&t=152s)  ·  [Skill: import](../skills/rbx-import/SKILL.md)  ·  [API MeshPart](https://create.roblox.com/docs/reference/engine/classes/MeshPart)

Keep stable names and import settings. Treat geometry and the controllers or constraints added in Studio as separate concerns.

**Try it in Studio.** Reimport a resized door in a copy. Check the pivot, handle, anchoring and opening motion.

## 16 · Test a warm device

[Hardware Testing Guide · 7:15](https://www.youtube.com/watch?v=m6zSJpk6neU&t=435s)  ·  [Skill: mobile](../skills/rbx-mobile/SKILL.md)  ·  [API Stats](https://create.roblox.com/docs/reference/engine/classes/Stats)

A minute on a cold phone tells you little about a long play session. Repeat the same route on real hardware.

**Try it in Studio.** Measure frame times at the start and after fifteen minutes at the same graphics setting.

## 17 · Name actions, not buttons

[How the Input Action System works on Roblox · 1:50](https://www.youtube.com/watch?v=Fg-Ksoa7b-s&t=110s)  ·  [Skill: input](../skills/rbx-input/SKILL.md)  ·  [API InputAction](https://create.roblox.com/docs/reference/engine/classes/InputAction)

Map keyboard, gamepad and touch to a shared intent. Enable actions by context so a single input cannot trigger competing actions.

**Try it in Studio.** Open the menu while moving. Confirming a button must not trigger a jump.

## 18 · Give a guard a stopping rule

[How to make guard NPCs using a state machine · 1:37](https://www.youtube.com/watch?v=nlVpAZEkxgo&t=97s)  ·  [Skill: npc](../skills/rbx-npc/SKILL.md)  ·  [API PathfindingService](https://create.roblox.com/docs/reference/engine/classes/PathfindingService)

Define entry, exit and transition conditions for each state. Do not recalculate a patrol path every frame.

**Try it in Studio.** Lose the target around a corner. The guard should finish searching and return to patrol without circling.

## 19 · Design for partial client worlds

[How client-server architecture works on Roblox · 4:49](https://www.youtube.com/watch?v=ougjxNrDvQo&t=289s)  ·  [Skill: stream](../skills/rbx-stream/SKILL.md)  ·  [API Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)

Streaming can leave an area present on the server but absent on a client. Local absence does not prove an object was destroyed.

**Try it in Studio.** Join with a second player far away, then approach each other. Objects should become usable without an endless wait.

## 20 · Separate landmarks from detail

[Manage level of detail settings on Roblox · 3:13](https://www.youtube.com/watch?v=Wwj8EkMWFhI&t=193s)  ·  [Skill: stream](../skills/rbx-stream/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Preserve distant silhouettes that help players navigate. Small props do not need the same level of detail.

**Try it in Studio.** Travel the route both ways. You should recognize the destination before the small props load.

## 21 · Balance an arena by travel time

[How to design a 3-lane FPS map on Roblox · 1:56](https://www.youtube.com/watch?v=fGaiAvh7Q-4&t=116s)  ·  [Skill: map](../skills/rbx-map/SKILL.md)  ·  [API SpawnLocation](https://create.roblox.com/docs/reference/engine/classes/SpawnLocation)

An arena does not have to be symmetrical. Measure how long each side needs to reach the center before decorating.

**Try it in Studio.** Run five starts per side at equal speed. Compare median times, then repeat with the actual movement abilities enabled.

## 22 · Make a modular building kit

[How to make an Asset Repository on Roblox · 0:54](https://www.youtube.com/watch?v=T8XuL1CPEQI&t=54s)  ·  [Skill: map](../skills/rbx-map/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Group pieces by purpose: corners, openings, solid walls and cover. Agree on a grid size and pivot convention.

**Try it in Studio.** Build a corridor and replace one segment with a doorway without moving either neighbor.

## 23 · Prevent camera snap

[How to manipulate the camera on Roblox · 3:23](https://www.youtube.com/watch?v=Iht0ddcLWFU&t=203s)  ·  [Skill: camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Prepare the handoff to the normal camera controller before the transition ends. Match the final cinematic pose to the expected gameplay pose.

**Try it in Studio.** Respawn during the transition. The camera should follow the new character instead of staying in script control.

## 24 · Reduce client memory use

[Minimize client memory usage on Roblox · 8:19](https://www.youtube.com/watch?v=OCUZKJJR-TE&t=499s)  ·  [Skill: profiling](../skills/rbx-profiling/SKILL.md)  ·  [API ServerStorage](https://create.roblox.com/docs/reference/engine/classes/ServerStorage)

Separate sounds and models the client needs immediately from assets that can remain on the server.

**Try it in Studio.** Measure client memory before and after moving unused assets. Check that the first use of each asset still feels responsive.

## 25 · Organize code by feature

[Code organization on Roblox · 5:08](https://www.youtube.com/watch?v=jLNgutvbALY&t=308s)  ·  [Skill: luau](../skills/rbx-luau/SKILL.md)  ·  [API ModuleScript](https://create.roblox.com/docs/reference/engine/classes/ModuleScript)

Group related code by responsibility while keeping public modules separate from server-only decisions.

**Try it in Studio.** Remove an optional feature. Inventory and the round loop should still start.

## 26 · Order module dependencies

[Single vs Multi script architecture on Roblox · 8:27](https://www.youtube.com/watch?v=Yxh8IsUIsZk&t=507s)  ·  [Skill: luau](../skills/rbx-luau/SKILL.md)  ·  [API ModuleScript](https://create.roblox.com/docs/reference/engine/classes/ModuleScript)

A single entry point cannot fix circular dependencies. Separate object setup from connecting live events.

**Try it in Studio.** Start components in a different order. A missing dependency should produce a useful error rather than hang.

## 27 · Pick the right rollback

[How to version control on Roblox · 3:45](https://www.youtube.com/watch?v=sU9nTX0JFyY&t=225s)  ·  [Skill: releases](../skills/rbx-releases/SKILL.md)  ·  [API PackageLink](https://create.roblox.com/docs/reference/engine/classes/PackageLink)

Place versions, shared packages and individual scripts have different recovery scopes. Identify what needs to change before replacing anything.

**Try it in Studio.** In a copy, roll back one change. Confirm the unrelated work is still there.

## 28 · Light particles deliberately

[How to polish your environment on Roblox · 11:19](https://www.youtube.com/watch?v=4kasDMSDvcQ&t=679s)  ·  [Skill: vfx](../skills/rbx-vfx/SKILL.md)  ·  [API ParticleEmitter](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter)

Tune color, transparency and light influence before increasing the particle count.

**Try it in Studio.** Compare the effect at noon and at night. It should remain legible without hiding the route.

## 29 · Distinguish a leak from a spike

[How to find and fix memory leaks on Roblox · 4:22](https://www.youtube.com/watch?v=x1JgsC8c8VQ&t=262s)  ·  [Skill: session](../skills/rbx-session/SKILL.md)  ·  [API Stats](https://create.roblox.com/docs/reference/engine/classes/Stats)

Compare Luau heap categories at the same point in successive rounds. Look for references that survive teardown.

**Try it in Studio.** After ten rounds, check player tables and connections. A sawtooth graph on its own does not prove a leak.

## 30 · Smooth a moving target

[How to use SmoothDamp for smooth UX on Roblox · 1:36](https://www.youtube.com/watch?v=RYzj4TjiMyE&t=96s)  ·  [Skill: menu](../skills/rbx-menu/SKILL.md)  ·  [API TweenService](https://create.roblox.com/docs/reference/engine/classes/TweenService)

Feed the velocity returned by SmoothDamp into the next call. Resetting it every frame breaks continuity.

**Try it in Studio.** Reverse direction abruptly at 30 and 60 frames per second. Compare settling behavior and final stability.

## 31 · Replace blockouts with terrain

[How to customize lighting and edit terrain on Roblox · 7:26](https://www.youtube.com/watch?v=XgkmKxyRuWE&t=446s)  ·  [Skill: map](../skills/rbx-map/SKILL.md)  ·  [API Terrain](https://create.roblox.com/docs/reference/engine/classes/Terrain)

Preserve useful dimensions when translating the blockout to a voxel grid. Slopes can change travel times.

**Try it in Studio.** Repeat jumps and timed routes on the sculpted terrain. Fix the shape before painting materials.

## 32 · Reserve unreliable traffic for disposable updates

[Reliable vs Unreliable RemoteEvents on Roblox · 7:11](https://www.youtube.com/watch?v=n5uOVlCIUjI&t=431s)  ·  [Skill: remotes](../skills/rbx-remotes/SKILL.md)  ·  [API UnreliableRemoteEvent](https://create.roblox.com/docs/reference/engine/classes/UnreliableRemoteEvent)

A pointer can recover on its next position update. A purchase or round result must rely on authoritative, recoverable server state.

**Try it in Studio.** Interrupt visual updates. The pointer should expire while the score remains correct and can be synchronized again.

## 33 · Choose the right clock

[How to work with time in Roblox development · 7:52](https://www.youtube.com/watch?v=VE56HDVNibI&t=472s)  ·  [Skill: rounds](../skills/rbx-rounds/SKILL.md)  ·  [API Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)

Server uptime cannot recover a deadline after reconnecting elsewhere. Distinguish elapsed time, shared simulation time and persistent dates.

**Try it in Studio.** Reconnect to a different server during a cooldown. Check that the timer converges on the same expiry.

## 34 · Guide players without permanent arrows

[How to graybox on Roblox · 7:01](https://www.youtube.com/watch?v=T--CNfkfBBQ&t=421s)  ·  [Skill: map](../skills/rbx-map/SKILL.md)  ·  [API BasePart](https://create.roblox.com/docs/reference/engine/classes/BasePart)

Place a distinctive landmark beyond each decision point while the map is still a blockout. Add detail only after testing readability.

**Try it in Studio.** Ask a newcomer to find the route without instructions. Record the first junction where they hesitate.

## 35 · Find the first incorrect state

[How to use Roblox Studio's debugger · 8:45](https://www.youtube.com/watch?v=yOmPc2g8tbY&t=525s)  ·  [Skill: debug](../skills/rbx-debug/SKILL.md)  ·  [API Script](https://create.roblox.com/docs/reference/engine/classes/Script)

Trace the call stack backwards from the visible symptom. Compare variables at the last point where they were correct.

**Try it in Studio.** Set a conditional breakpoint for just one round. Identify the responsible call instead of hiding the result.

## 36 · Share a visual language across screens

[How to style your UI on Roblox · 4:22](https://www.youtube.com/watch?v=_k1ea0OIKaU&t=262s)  ·  [Skill: menu](../skills/rbx-menu/SKILL.md)  ·  [API StyleSheet](https://create.roblox.com/docs/reference/engine/classes/StyleSheet)

Name colors by purpose and centralize component states. One theme change should reach both the lobby and settings.

**Try it in Studio.** Change the accent once. Check hover, gamepad focus and disabled buttons as well as the default state.

## 37 · Measure physics cost

[How to optimize performance on Roblox · 7:50](https://www.youtube.com/watch?v=VDO_amtWfDw&t=470s)  ·  [Skill: profiling](../skills/rbx-profiling/SKILL.md)  ·  [API BasePart](https://create.roblox.com/docs/reference/engine/classes/BasePart)

Identify what actually needs to move before rewriting scripts. Static decoration should not require constant physics simulation.

**Try it in Studio.** Anchor noninteractive scenery in a copy and repeat the route. Compare physics step durations.

## 38 · Read slow frames

[How to use the MicroProfiler on Roblox · 2:19](https://www.youtube.com/watch?v=XLCZfGEm9tU&t=139s)  ·  [Skill: profiling](../skills/rbx-profiling/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

At 60 frames per second each frame has about 16.7 milliseconds. Inspect a slow frame in detail rather than relying on an average.

**Try it in Studio.** Compare captures of the same route. Isolate the overrun, change one variable and measure again.

## 39 · Understand discovery without promising virality

[How the “Recommended for You” algorithm works on Roblox · 0:51](https://www.youtube.com/watch?v=K7jsk3bzmvE&t=51s)  ·  [Skill: retention](../skills/rbx-retention/SKILL.md)  ·  [API AnalyticsService](https://create.roblox.com/docs/reference/engine/classes/AnalyticsService)

Distinguish candidate selection from ranking. Keep paid traffic separate from players who found the experience on Home.

**Try it in Studio.** For two thumbnail variants, compare cohorts from the same source, then compare in-game engagement.

## 40 · Dress a map without obscuring routes

[How to polish a 3-lane FPS map on Roblox · 9:43](https://www.youtube.com/watch?v=-Q9mg1hyqMY&t=583s)  ·  [Skill: map](../skills/rbx-map/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Use materials and environmental storytelling to distinguish areas. Keep collision volumes consistent with the blockout.

**Try it in Studio.** Repeat every route after the art pass. Identify props that slow movement or hide a turn.
