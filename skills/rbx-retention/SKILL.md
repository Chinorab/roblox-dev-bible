---
name: rbx-retention
description: "Analyze D1 retention cohorts and second-round rate without confusing correlation with causation."
---

# Test a reason to return

> "Does showing a rematch option really make players return?"

## Workflow

1. Test a hypothesis: making the rematch button easier to find increases second-round starts. Divide the number of unique players starting round two by the number eligible after round one.
2. Measure D1 retention separately: group new players by their first day and check who returns the next day. Exclude incomplete cohorts; compare similar platforms and traffic sources.
3. For an approved experiment, assign each player a stable variant, change only the presentation and decide the duration and success criterion in advance. Otherwise label the result as observational.
4. Track loading time, early exits and errors too. Provide a clear exit without pressure to replay.

**Pitfall:** Longer session duration may simply come from a blocking screen.

## Acceptance criteria

Fictional example 12/40 versus 18/45 gives 30% versus 40%, +10 points. Show sample sizes and limitations; do not promise improvement from a small observed difference.

## Resources

- [Roblox · retention](https://create.roblox.com/docs/production/analytics/retention)
- [Roblox · engagement](https://create.roblox.com/docs/production/analytics/engagement)
- [Roblox · acquisition](https://create.roblox.com/docs/production/analytics/acquisition)
- [Roblox video · 1:03](https://www.youtube.com/watch?v=-CdXP025MvU&t=63s)
