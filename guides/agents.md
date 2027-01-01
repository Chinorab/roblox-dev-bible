# Use these skills with a development assistant

## Without installation

A skill is a self-contained folder, not a Studio plugin. Supply its SKILL.md and any accompanying Luau files. If the agent can read the repository, give it the path. Describe the desired outcome, what must be preserved and how to prove success.

> Read skills/rbx-footsteps/SKILL.md and its module. Inspect the existing tracks and sounds first. Explain why two steps play on one contact. In a local copy, modify footsteps only, preserving ambience. If Studio is available compare wood, concrete and jumping from two clients. Distinguish observations, hypotheses and unexecuted tests. Do not publish.

Without access to a game:

> Using skills/rbx-pathfinding/SKILL.md, write a minimal test of an agent moving in circles without approaching a waypoint. Explain when to reset Progress. I want a simulation outside the engine, not account access.

## Copy only needed skills

From the repository root with Python 3.9+. On Windows substitute `py -3` if needed; macOS/Linux `python3`. No dependency download.

```sh
python tools/bible.py list
python tools/bible.py list material
python tools/bible.py show rbx-footsteps
python tools/bible.py check
python tools/bible.py install rbx-footsteps rbx-ik --dest "../studio-kit"
python tools/bible.py install rbx-footsteps rbx-ik --dest "../studio-kit" --apply
```

The first install previews; the second copies two folders. Unknown or existing targets are rejected before copying. If a system error interrupts a copy, inspect partially written folders. No agent path presumed, no account connection. For compatible tools specify the project's skills folder after confirming conventions and permissions. Reload if necessary. To undo, remove only folders you just added.

## Combine without conflicting authors

| Project | Reading order | Checkpoint |
| :-- | :-- | :-- |
| Camp co-op | rbx-camp → rbx-remotes → rbx-multiplayer | Two clients cannot consume two kits for one cell. |
| Walking character | rbx-animation → rbx-ik → rbx-footsteps | Witness sees gesture; one sound per step. |
| Living town | rbx-bridge → rbx-pathfinding → rbx-npc → rbx-stream | Validate passage before NPC choices. |
| Mobile release | rbx-menu → rbx-accessibility → rbx-mobile → rbx-profiling | Reachable by thumb, understandable muted, measured on hardware. |
| Retention | rbx-onboarding → rbx-funnel → rbx-retention | Separate immediate success, rematch and next-day return. |

Delegate reviews if needed but choose one integrator per shared resource. Never supply cookies, tokens or player data. Permission to edit a copy is not permission to publish.

**Ask for a report:** initial reproducible state · files changed · smallest sufficient change · tests actually run and results · remaining checks · rollback point.
