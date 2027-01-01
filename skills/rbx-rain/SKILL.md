---
name: rbx-rain
description: "Add credible local precipitation with roof sensing, splashes and audio transitions."
---

# Keep rain outside shelters

> "Rain goes through roofs and stops abruptly at doors."

## Workflow

1. Replicate weather state only. Use a small emitter grid around each client camera rather than covering the whole map.
2. For each column, raycast opposite the drop trajectory toward the sky, excluding characters and weather props. Tilt the ray for wind. Distribute probes across frames.
3. Under shelter, disable obstructed columns only. Handle existing particles when location changes suddenly; reserve splashes for exposed visible ground.
4. Blend outdoor sound using the proportion of uncovered columns. In lightweight mode disable splashes before the main layer.

**Pitfall:** One ray overhead makes the entire street's weather vanish when the player enters a building.

## Acceptance criteria

Stop halfway under an awning, then cross a door diagonally. No indoor drops, outdoor rain remains visible when looking outside.

## Resources

- [Roblox · particle-emitters](https://create.roblox.com/docs/effects/particle-emitters)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · global-wind](https://create.roblox.com/docs/environment/global-wind)
- [Roblox video · 6:16](https://www.youtube.com/watch?v=awH9TlwM6d4&t=376s)
