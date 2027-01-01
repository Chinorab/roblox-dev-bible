---
name: rbx-debug
description: "Use Output, breakpoints and call stacks to isolate a reproducible Luau regression."
---

# Find the first divergence

> "The rematch button vanishes every third game."

## Workflow

1. Keep the action sequence and initial state fixed. Compare a successful run with a failing one on a test copy.
2. Filter Output by server or client. Add short traces at three boundaries: source event, state write and rendering. Include round number and local sequence, without sensitive data.
3. Set a conditional breakpoint on the first divergent write. Inspect locals and stack; verify values captured by callbacks.
4. If pausing hides the problem, use bounded in-memory traces instead. Fix the earliest break and remove temporary instrumentation.

**Pitfall:** The last visible error may result from a much earlier initialization failure.

## Acceptance criteria

Provide minimal reproduction, violated invariant and failures before/after for the same run series. Keep a check that failed before the fix.

## Resources

- [Roblox · debugging](https://create.roblox.com/docs/studio/debugging)
- [Roblox · output](https://create.roblox.com/docs/studio/output)
