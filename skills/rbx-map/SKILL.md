---
name: rbx-map
description: "Evaluate an original multiplayer map for route timing, readability and pacing before decoration."
---

# Prototype a compact arena

> "The level feels like an endless hallway."

## Workflow

1. Sketch an original graph: two starting areas, central landmark, high and low routes and cross-links. Give each route a distinct purpose.
2. Graybox using the actual movement controller. Time routes from each side with and without traversal abilities.
3. Trace what is visible from entrances and intersections. Shorten empty segments and check that one shortcut does not invalidate every other route.
4. Swap teams halfway through the test. Change one connection at a time; add materials and landmarks after validating circulation.

**Pitfall:** Visual symmetry does not guarantee equal access times when a jump works only one way.

## Acceptance criteria

Deliver annotated plan, median route times and two locations where testers hesitate. Repeat with a beginner and experienced player.

## Resources

- [Roblox · collisions](https://create.roblox.com/docs/workspace/collisions)
- [Roblox · testing-modes](https://create.roblox.com/docs/studio/testing-modes)
- [Roblox video · 5:35](https://www.youtube.com/watch?v=fGaiAvh7Q-4&t=335s)
