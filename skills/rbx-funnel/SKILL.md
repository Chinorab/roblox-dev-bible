---
name: rbx-funnel
description: "Instrument onboarding with AnalyticsService and distinguish abandonment, duplicates and skipped steps."
---

# Measure the first minute

> "How many newcomers place their first tent?"

## Workflow

1. Define the eligible population and observable sequence: join, kit obtained, area reached, first server-approved placement. Record exact definition of each step.
2. Choose LogOnboardingFunnelStepEvent for one-time onboarding; for repeated flows create attempt ID and use documented recurring steps. Do not change numeric step meanings mid-analysis.
3. Deduplicate observations on the server. Ignore invalid transitions and use short categories, not names or free text. Telemetry failure must not slow gameplay.
4. Use an in-memory collector in Studio. Actual funnel analytics requires server of a published experience; distinguish simulated test from real collection.

**Pitfall:** Skipped steps can affect reporting interpretation; verify counting rules before attributing abandonment to UI.

## Acceptance criteria

Replay join → kit → kit → area → rejection → accepted. Steps 1–4 exactly once. Report counts and each rate denominator.

## Resources

- [Roblox · funnel-events](https://create.roblox.com/docs/production/analytics/funnel-events)
- [Roblox · custom-fields](https://create.roblox.com/docs/production/analytics/custom-fields)
