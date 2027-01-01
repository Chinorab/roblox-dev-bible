# Reproducible checks

From repository root, offline:

```sh
python tools/bible.py check
python -B -m unittest discover -s tests -v
```

The first verifies project frontmatter, skill links, table of contents and references in local indexes. It does not check live HTTP status. Python tests exercise the real CLI and copy into temporary directories, without modifying agent configuration.

With [Luau](https://github.com/luau-lang/luau/releases) executables in PATH (first verification used 0.751):

```sh
luau tests/rules.luau
luau-analyze tests/rules.luau
python tools/compile.py
```

- **Execution:** 38 pure-rule checks (placement, stagnation, rate limiting, rankings, migration, receipt, spawn, particles).
- **Analysis:** type checking of tests and imported pure modules. Standalone analyzer does not define Studio engine classes.
- **Compilation:** runs luau-compile on all .luau files under skills, examples and tests. Does not execute Studio APIs.

## Still needs Studio validation

| Scene | Protocol | Expected evidence |
| :-- | :-- | :-- |
| [Camp](../examples/camp/README.md) | Two clients, contested cell | One reservation, explained rejection and second kit retained. |
| [R15 grip](../skills/rbx-ik/SKILL.md) | Two avatars, grab/release | Stable hand, natural elbow, no abandoned control. |
| [Footsteps](../skills/rbx-footsteps/SKILL.md) | Two materials, jump, remote witness | One sound per contact, none airborne. |
| [Mobile](../skills/rbx-mobile/SKILL.md) | Orientation and touch on phone | Reachable controls and stable memory across rounds. |

Record Studio version, scenario, measurement and test limitations. Offline checks cannot replace validation inside a published experience. Real purchases and production accounts are unnecessary for local tests.
