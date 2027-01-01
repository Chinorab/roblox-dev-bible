---
name: rbx-profiling
description: "Identify CPU, rendering or network costs with MicroProfiler and validate reproducible optimization."
---

# Find slow frames

> "The game is smooth except when the train arrives."

## Workflow

1. Record when the issue occurs. Keep the device, graphics quality, route, camera and player count fixed. Separate first load from repeat journeys. Measure milliseconds per frame; 60 FPS is about 16.7 ms.
2. Take MicroProfiler captures before and during the spike. Separate client and server. Add debug.profilebegin and debug.profileend around short non-yielding blocks with no unclosed early return.
3. Isolate one variable: disable a local rendering layer, suspend a task in a test copy or count messages. Compare measured cost, not just colored bars.
4. Correct the responsible block then repeat the same route several times. Compare median and 95th percentile on comparable durations; check memory and image quality.

**Pitfall:** Average FPS can hide a conspicuous pause every five seconds.

## Acceptance criteria

Report platform, scenario, frame count, median, p95, peak and likely cause per measurement. If no capture is available, supply protocol, never invented gains.

## Resources

- [Roblox · microprofiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [Roblox · identify](https://create.roblox.com/docs/performance-optimization/identify)
- [Roblox · scriptprofiler](https://create.roblox.com/docs/studio/optimization/scriptprofiler)
