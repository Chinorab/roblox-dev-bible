---
name: rbx-input
description: "Unify keyboard, touch and gamepad via InputContext, InputAction and InputBinding without duplicate triggers."
---

# One action across devices

> "Open inventory on mobile and controller without also jumping."

## Workflow

1. Map intent → context → binding. Separate single press, hold and directional value. Check reserved controls and text-input focus.
2. Create one InputAction per intent attached to InputContext, with InputBindings. Route the touch button through the same intent; remove old listeners only after comparison.
3. When opening the inventory, suspend conflicting actions and reset active holds. When the inventory closes or loses focus, restore the appropriate context.
4. Show hints for the preferred input and update them without creating new subscriptions. Actions changing world state still pass through the server.

**Pitfall:** Touch devices can also receive keyboard and controller input; do not lock mode at login.

## Acceptance criteria

Hold sprint, open inventory, release, switch devices and close. Expect no stuck sprint and one state change per activation.

## Resources

- [Roblox · input-action-system](https://create.roblox.com/docs/input/input-action-system)
- [Roblox · controller-emulator](https://create.roblox.com/docs/studio/controller-emulator)
- [Roblox video · 2:38](https://www.youtube.com/watch?v=Fg-Ksoa7b-s&t=158s)
