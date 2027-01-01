---
name: rbx-mobile
description: "Separate memory, touch and thermal issues from layout defects on mobile devices."
---

# Validate on physical mobile hardware

> "PC runs fine but my phone slows after several games."

## Workflow

1. Start with the device emulator: safe areas, orientation and thumb reach. Locate hover-dependent or right-click controls.
2. On a test device, record model/category, quality, network and duration. Replay the same route at startup and after several rounds without restarting.
3. Record memory and frame times at lobby, peak and return. If memory rises each round count retained instances and connections; if cost drifts with stable memory compare heating and graphics settings.
4. Reduce transparency, effects and distant content first. Preserve interaction cues and readability. Test concurrent movement, camera and touch actions.

**Pitfall:** A resized window does not reproduce memory pressure or touch latency.

## Acceptance criteria

Provide emulator versus hardware columns. Record unavailable measurements, first-to-last round changes and gestures impractical for two thumbs.

## Resources

- [Roblox · test-on-hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)
- [Roblox · device-simulator](https://create.roblox.com/docs/studio/device-simulator)
- [Roblox · performance](https://create.roblox.com/docs/production/analytics/performance)
- [Roblox video · 0:00](https://www.youtube.com/watch?v=m6zSJpk6neU&t=0s)
