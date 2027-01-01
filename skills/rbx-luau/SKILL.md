---
name: rbx-luau
description: "Extract a strictly typed Luau rule for scoring, thresholds or timing that can be tested without Studio."
---

# Isolate a game rule

> "Why does the victory counter trigger twice?"

## Workflow

1. Identify every writer of the counter. Let the server own the score and have the HUD read confirmed state.
2. Extract a ModuleScript without game or clock dependencies. Pass numbers explicitly: `local function crossed(before: number, after: number, goal: number): boolean`, `return before < goal and after >= goal`, `end`, `return crossed`. Enable `--!strict`.
3. Decide whether a score decrease can reopen the threshold. If not, keep a flag per round in the server controller and set it before any yielding operation.
4. Connect the module to one transition and remove competing notifications after comparison. Module caching does not create shared memory between client and server.

**Pitfall:** An exact equality check misses a jump from 9 directly to 12.

## Acceptance criteria

With goal 10, test 9→9, 9→10, 9→12 and 10→11: false, true, true, false. Simulate two notifications in one frame; grant one victory. Provide the input/output table.

## Resources

- [Roblox · type-checking](https://create.roblox.com/docs/luau/type-checking)
- [Roblox · module](https://create.roblox.com/docs/scripting/module)
