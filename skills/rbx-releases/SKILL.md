---
name: rbx-releases
description: "Prepare rollback checkpoints, diagnose Studio-versus-live differences and safeguard place migrations."
---

# Return to a known good version

> "My fix works in Play but not in the live Roblox game."

## Workflow

1. Identify the experience, its start place, the version under test and the live version. Compare running server with game.PlaceId and game.PlaceVersion. Local save does not imply publish.
2. Record dependencies not covered by the place version: data, remote settings, asset permissions, other places. Document rollback version and schema constraints.
3. On a copy replay entry, transitions and old save recovery. Validate coexistence of old and new servers before changing contracts.
4. Prepare release notes and measurable stop criteria. Do not publish, restore or restart servers without explicit permission. After authorization verify version in a fresh server.

**Pitfall:** Reopening an old place version does not restore DataStore profiles.

## Acceptance criteria

Provide local / saved / published / observed matrix, unknowns and separate code and data rollback procedures.

## Resources

- [Roblox · version-history](https://create.roblox.com/docs/projects/version-history)
- [Roblox · update-games](https://create.roblox.com/docs/projects/update-games)
- [Roblox · publish-games-and-places](https://create.roblox.com/docs/production/publishing/publish-games-and-places)
