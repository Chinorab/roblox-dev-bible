# Roblox Dev Bible

Practical recipes for Roblox Studio. Start with a symptom like **“My bot walks in circles”**, find the relevant Luau code, then run a test that tells you whether the fix worked.

**37 skills** across 6 tracks · **10 Luau modules** · **40 video workshops** · **1 multiplayer lab**

[**Download the ZIP**](https://github.com/Chinorab/roblox-dev-bible/archive/refs/heads/main.zip) · [First script](guides/getting-started.md) · [Multiplayer lab](examples/camp/README.md) · [Agent setup](guides/agents.md) · [Video workshops](sources/workshops.md) · [Tests](tests/README.md)

Unzip the folder and open `sources/Explorer.html` in your browser. Search offline, read a guide, or click **Copy agent prompt** to take the instructions and code into your coding assistant. No account or setup required.

![Offline explorer showing the footstep sound workflow and the Copy agent prompt button](sources/preview.png)

## Try the two-player challenge

Two players try to pitch a tent on the same plot. Can you make sure only one tent appears and the other player keeps their kit?

Open [Bivouac.rbxlx](examples/camp/Bivouac.rbxlx) in Studio as a **separate local place**. The ground, spawn and four scripts are included. Start two clients and follow the [test instructions](examples/camp/README.md). The place has been built and inspected, but not playtested in Studio. For more exercises, try the [nine field tests](sources/field-test.md).

## Pick an entry point

| Goal | Start here |
| :-- | :-- |
| Understand Script, ModuleScript and Output | [Rank two tied teams](guides/getting-started.md) |
| Fix a specific problem | Find your symptom in the tables below. |
| Explore offline | Download and extract the ZIP, then open [sources/Explorer.html](sources/Explorer.html) in your browser. Official reference sites and videos require Internet. |
| Give an agent a precise mission | [Select and copy SKILL.md folders](guides/agents.md) |
| Understand coverage | [Source methodology and index](sources/README.md) · [Video exercises](sources/workshops.md) |

A **skill** describes a concrete situation, a workflow, a pitfall and acceptance criteria. **◆** denotes an included Luau module. Adapt examples to your game; locally tested logic does not prove a scene works in Studio.

## Rapid diagnosis

| Symptom | Check first | Then |
| :-- | :-- | :-- |
| NPC stalls at exit | [Collision volumes](skills/rbx-bridge/SKILL.md) | [Progress toward waypoint](skills/rbx-pathfinding/SKILL.md) |
| Sounds double after death | [Subscription lifetime](skills/rbx-session/SKILL.md) | [Footstep triggers](skills/rbx-footsteps/SKILL.md) |
| Animation invisible to other players | [Track replication](skills/rbx-animation/SKILL.md) | [Procedural pose](skills/rbx-ik/SKILL.md) |
| Purchase seems missing | [Profile load](skills/rbx-data/SKILL.md) | [Replay fictional receipt](skills/rbx-purchases/SKILL.md) |
| Live differs from Studio Play | [Actual place version](skills/rbx-releases/SKILL.md) | [Client comparison](skills/rbx-multiplayer/SKILL.md) |

## Command line

Python 3.9+, no dependencies. Substitute `py -3` on Windows or `python3` on macOS/Linux if needed. Python is optional for manual reading.

```sh
python tools/bible.py list material
python tools/bible.py show rbx-footsteps
python tools/bible.py check
python tools/bible.py install rbx-footsteps rbx-ik --dest "../studio-kit"
```

The last command is a **preview**. Add `--apply` to copy only the selected folders. No global installation or overwrites. [Instructions](guides/agents.md).

## Six tracks

### 01 · Core systems

| Skill | Concrete problem |
| :-- | :-- |
| [Isolate a game rule](skills/rbx-luau/SKILL.md) | Why does the victory counter trigger twice? |
| [One subscription per character life](skills/rbx-session/SKILL.md) | After three deaths, a click plays the same sound four times. |
| [Validate a network intent](skills/rbx-remotes/SKILL.md) ◆ | The player should open a chest, not choose their reward. |
| [Reproduce a two-client failure](skills/rbx-multiplayer/SKILL.md) | Everything works for me, but my friend cannot see the door. |
| [Finish a round without duplicate winners](skills/rbx-rounds/SKILL.md) ◆ | Show the correct winning team, including ties. |
| [Find the first divergence](skills/rbx-debug/SKILL.md) | The rematch button vanishes every third game. |

### 02 · Worlds and NPCs

| Skill | Concrete problem |
| :-- | :-- |
| [Place a tent in multiplayer](skills/rbx-camp/SKILL.md) ◆ | Show where to pitch the tent and why placement is rejected. |
| [Seal collision gaps on bridges](skills/rbx-bridge/SKILL.md) | Players cross railings but hit an invisible edge. |
| [Get NPCs out of loops](skills/rbx-pathfinding/SKILL.md) ◆ | My bots walk but never leave their area. |
| [Give an NPC a state machine](skills/rbx-npc/SKILL.md) | The guard keeps switching directions when two players pass. |
| [Distribute respawns](skills/rbx-spawn/SKILL.md) ◆ | Sometimes both teams start in a dead end. |
| [Prototype a compact arena](skills/rbx-map/SKILL.md) | The level feels like an endless hallway. |
| [Handle streamed worlds](skills/rbx-stream/SKILL.md) | Returning to the village, I cannot open some doors. |

### 03 · Animation, audio and visuals

| Skill | Concrete problem |
| :-- | :-- |
| [Make footsteps match the ground](skills/rbx-footsteps/SKILL.md) ◆ | I want a different sound on stone starting with the very first step. |
| [Separate ambience, voice and effects](skills/rbx-mix/SKILL.md) | I need to hear instructions and steps over the wind. |
| [Diagnose voice chat without blocking play](skills/rbx-voice/SKILL.md) | The microphone icon appears but my teammate cannot hear me. |
| [Place an R15 hand on a handle](skills/rbx-ik/SKILL.md) ◆ | The left hand floats in front of the handle while walking. |
| [Replicate character animation](skills/rbx-animation/SKILL.md) | My avatar waves but other players cannot see it. |
| [Budget particles without losing feedback](skills/rbx-vfx/SKILL.md) ◆ | Sparks cause frame drops whenever several players arrive. |
| [Keep rain outside shelters](skills/rbx-rain/SKILL.md) | Rain goes through roofs and stops abruptly at doors. |
| [Inspect Blender models in Studio](skills/rbx-import/SKILL.md) | A hinge rotates around the center of the building after import. |

### 04 · UI and interaction

| Skill | Concrete problem |
| :-- | :-- |
| [Fit the lobby on a small screen](skills/rbx-menu/SKILL.md) | The NPC settings panel slides underneath the player banner. |
| [Respect player accessibility preferences](skills/rbx-accessibility/SKILL.md) | When muted, I cannot tell that the bridge will open. |
| [One action across devices](skills/rbx-input/SKILL.md) | Open inventory on mobile and controller without also jumping. |
| [Return camera to the current avatar](skills/rbx-camera/SKILL.md) | When leaving lobby the camera remains on the mannequin. |
| [Build interruptible dialogue](skills/rbx-dialogue/SKILL.md) | Skip the text without accidentally choosing a response. |
| [Translate without breaking placeholders](skills/rbx-localization/SKILL.md) | Victory text fits in English but breaks in French. |

### 05 · Persistence and operations

| Skill | Concrete problem |
| :-- | :-- |
| [Migrate saves without overwriting them](skills/rbx-data/SKILL.md) ◆ | Old profiles store gold; new ones use coins. |
| [Grant a purchase exactly once](skills/rbx-purchases/SKILL.md) ◆ | Retrying one receipt must not grant coins twice. |
| [Distribute work across servers](skills/rbx-queue/SKILL.md) | A server disappearing should not leave a group request stuck. |
| [Find slow frames](skills/rbx-profiling/SKILL.md) | The game is smooth except when the train arrives. |
| [Validate on physical mobile hardware](skills/rbx-mobile/SKILL.md) | PC runs fine but my phone slows after several games. |
| [Return to a known good version](skills/rbx-releases/SKILL.md) | My fix works in Play but not in the live Roblox game. |

### 06 · Measure and improve

| Skill | Concrete problem |
| :-- | :-- |
| [Measure the first minute](skills/rbx-funnel/SKILL.md) | How many newcomers place their first tent? |
| [Test a reason to return](skills/rbx-retention/SKILL.md) | Does showing a rematch option really make players return? |
| [Show the real game in one image](skills/rbx-thumbnail/SKILL.md) | How do I show a unique mechanic without promising an absent feature? |
| [Let players play before explaining](skills/rbx-onboarding/SKILL.md) | With nobody online the first player waits and leaves. |

## Scope and verification

[Reproducible tests](tests/README.md) cover catalog structure, selective copies, example syntax and game logic without the engine. Physics, audio, replication and physical devices require separate validation. The video lessons are based on selected caption excerpts; the broader corpus is indexed, not exhaustively watched or manually read. See [source methodology](sources/README.md).

## Contribute a skill

1. Start with a reproducible problem rather than an API list.
2. Create `skills/rbx-topic/SKILL.md` following [this example](skills/rbx-footsteps/SKILL.md). Keep a one-line double-quoted description, title, Workflow and Acceptance criteria sections. Link indexed official Roblox sources and local modules.
3. Add a table-of-contents row, a negative test case and deterministic test for pure rules. Rebuild the explorer using `python sources/build.py` and run the checks.
4. State what was actually tested and what remains unverified. Do not include private identifiers, user projects, unauthorized media or production data.

This project is neither produced nor endorsed by Roblox. Linked resources belong to their respective authors. Sample values are starting points, not official engine limits.
