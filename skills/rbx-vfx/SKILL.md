---
name: rbx-vfx
description: "Create short ParticleEmitter effects with distance tiers and a shared local budget."
---

# Budget particles without losing feedback

> "Sparks cause frame drops whenever several players arrive."

## Workflow

1. Separate the confirmed game event from local rendering. Send position and effect type rather than physics instances. Deduplicate client-predicted events.
2. Orient an Attachment relative to the surface. For a burst set Rate to zero and Emit the count from Burst(distance, remaining, reduced). remaining is the shared budget decreased after each burst.
3. Cull invisible effects, reduce screen coverage and transparent layer lifetime. Keep alternative feedback visible when budget reaches zero.
4. Reuse emitters only when prior particles expire; cap active instances too. Compare MicroProfiler captures with identical camera.

**Pitfall:** Counting emitters alone does not measure live particles or overdraw.

## Acceptance criteria

Group twenty events in one frame. With budget 30 the total must not exceed 30; test 30 and 100 stud thresholds and reduced mode. Compare measured cost.

## Resources

- [Roblox · particle-emitters](https://create.roblox.com/docs/effects/particle-emitters)
- [Roblox · microprofiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [Adaptable Luau module](scripts/Burst.luau)
