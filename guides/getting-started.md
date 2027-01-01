# First test · Victory or tie?

Follow with Studio alone. No terminal, plugin, AI or publishing needed. Luau files are plain text to copy into the appropriate objects.

## A visible calculation in five steps

1. Open a separate empty test place and show **Explorer** and **Output**.
2. Under **ServerScriptService**, add a **ModuleScript** named `Result`; replace its contents with [Result.luau](../skills/rbx-rounds/scripts/Result.luau).
3. In the same service add a **Script** named `Trial` with:

```luau
local result = require(script.Parent:WaitForChild("Result"))
local function display(scores)
    local mode, leaders = result(scores)
    print(mode, table.concat(leaders, ", "))
end

display({Coral = 7, Jade = 7})
display({Coral = 7, Jade = 8})
display({})
```

4. Play and inspect server Output. Expect `tie Coral, Jade`, `winner Jade` and `empty` (prefixes and spaces may vary).
5. Stop Play. Add a third team scoring 7 in first call. Predict order before running again. The module sorts tied identifiers for a stable podium.

**Why two files?** The ModuleScript returns a function; the Script decides when to call it. We can test ranking without camera, network or full round.

## Where does everything else go?

| Object | Role | Pitfall |
| :-- | :-- | :-- |
| ServerScriptService | Server decisions and private modules | UI must not write score. |
| ReplicatedStorage | Shared contracts and visible modules | No secrets; client/server memory is separate. |
| StarterPlayerScripts | Persistent local player controllers | Don't reinstall shortcuts every respawn. |
| StarterCharacterScripts | Character-lifetime behavior | Disconnect events from old lives. |
| StarterGui → PlayerGui | UI template then live player copy | Editing template alone may not affect live copy. |
| Workspace | Visible, potentially streamed world | Distant client may not have all parts. |

## Minimal debugging

- Nothing in Output: confirm second object is an enabled Script and server filter is visible.
- Waiting for Result: both objects must be siblings and module named exactly Result.
- Require error: read the first ModuleScript error, not merely the last caller line.
- Success: try the [camp lab](../examples/camp/README.md) to separate local preview and server decision.

References: [Script locations](https://create.roblox.com/docs/scripting/locations), [ModuleScripts](https://create.roblox.com/docs/scripting/module), [testing modes](https://create.roblox.com/docs/studio/testing-modes).
