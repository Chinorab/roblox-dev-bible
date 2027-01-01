# Lab · Two players contest one cell

**Mission.** Preview a footprint on the ground, then place a small tent visible to both players. The server decides who gets the cell. The losing player retains their kit. No external images, accounts or services required in scripts.

### Quick start

Open the downloaded [Bivouac.rbxlx](Bivouac.rbxlx) in Roblox Studio as a **separate local place**. It includes the ground, a spawn point and four scripts. Skip to section 2. Once playing, move the camera back slightly and tilt it toward a nearby cell. The spawn point itself is occupied.

Rebuild after changing modules from repository root with [Rojo](https://rojo.space/docs/v7/project-format/) 7.8.1: `rojo build examples/camp/camp.project.json -o examples/camp/Bivouac.rbxlx`. No connection to a live game required.

### Manual alternative

In a **new Baseplate lab**, with no other gameplay scripts, keep horizontal anchored ground named `Baseplate` and spawn. Do not edit a public place. The model deliberately uses two simple geometric panels.

## 1. Install four files

Stop playtest. In Studio Explorer hover the parent, click **+**, choose type below, rename the object **without extension** and replace its contents with linked file. Names `Cell` and `Budget` must match exactly.

| Parent | Type and name | Content |
| :-- | :-- | :-- |
| ReplicatedStorage | ModuleScript · Cell | [Cell.luau](../../skills/rbx-camp/scripts/Cell.luau) |
| ServerScriptService | ModuleScript · Budget | [Budget.luau](../../skills/rbx-remotes/scripts/Budget.luau) |
| ServerScriptService | Script · Camp | [Camp.server.luau](Camp.server.luau) |
| StarterPlayer → StarterPlayerScripts | LocalScript · Camp | [Camp.client.luau](Camp.client.luau) |

Server creates `ReplicatedStorage.CampRequest`. Do not create a duplicate. Each player receives one tent per session; leaving frees the cell. No currency or persistent storage. Stop and restart to repeat after successful placement or cancellation.

## 2. Test solo

1. Use **Play**, not simulation without player. Walk away from spawn. Tilt camera toward ground a few steps ahead; center of view selects the cell.
2. Approach until footprint turns green and shows key such as `1:1`. Green means in range, not approved. Aiming at sky or another object hides preview.
3. Choose **Place**. Server rechecks 3D distance, ground support, occupancy and kit. Tent appears or rejection reason briefly shows. If your avatar is inside volume, step back.
4. Restart. Choose **Cancel**. Server must create no tent.

## 3. Prove arbitration with two clients

Use Studio **Server & Clients** with two clients. Position them on opposite sides outside the future tent, aiming at the same cell. Compare displayed keys before confirming.

| Action | Required result |
| :-- | :-- |
| A and B confirm same key | Only one Tent model in server Workspace. Other player gets rejection or must re-aim if tent already hides ground. |
| Rejected player aims elsewhere | Two tents visible from both clients. |
| A leaves | Only B's tent remains. |
| Solid part occupies some of the cell | Server rejects placement and preserves kit. |

## 4. Read the contract

```text
local camera → i,j indices → CampRequest → per-player budget
                                             │
        preview only                         ├─ life, kit, grid, distance
        (never replicated)                   ├─ 5 ground probes + empty box
                                             └─ reservation + server model
        local message ← success / reason ←────────────┘
```

Client can predict geometry because it knows the grid, but cannot write reservations. Arbitration is a non-yielding block in **one server Script**, not a cross-server transaction. Excess requests are ignored and UI unlocks after three seconds. Under longer latency responses can arrive after this timeout: associate request and response IDs for a multi-action version.

## Troubleshooting

- **Output mentions Cell or Budget:** check parent, ModuleScript type and capitalization.
- **Missing CampRequest:** inspect server Output first, then ground name, anchoring and orientation.
- **No footprint:** ensure center ray hits Baseplate directly, not SpawnLocation. Check LocalScript type and location under StarterPlayer.
- **Green preview, rejected placement:** expected when volume occupied. Move away from avatar, spawn plate or obstacle.

### Before using in a real game

This lab does not support Terrain, walls separating player from cell, private plots, persistent inventory or continuous construction. Start with [camp skill](../../skills/rbx-camp/SKILL.md) and [multiplayer verification](../../skills/rbx-multiplayer/SKILL.md). Validate in Studio before integration; local compilation does not execute physics or replication.
