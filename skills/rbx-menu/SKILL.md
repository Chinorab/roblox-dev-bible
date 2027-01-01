---
name: rbx-menu
description: "Redesign responsive menus without overlap while retaining touch and gamepad accessibility."
---

# Fit the lobby on a small screen

> "The NPC settings panel slides underneath the player banner."

## Workflow

1. Sketch the screen and its reading order. Reserve separate navigation, content and footer regions. Respect ScreenGui safe areas; separate decorative background from interactive controls.
2. Place options in UIListLayout with UIPadding. Keep the footer outside the scroll area. When height is insufficient, enable vertical AutomaticCanvasSize on a ScrollingFrame and verify the last item.
3. When minimum column widths no longer fit, replace the secondary preview with an expandable panel. Keep shared state when resizing.
4. Use GuiButton.Activated, set initial selection and return focus to the button that opened the panel when it closes. For modals, block background interactions too.

**Pitfall:** Raising ZIndex determines what gets hidden; it does not reserve space.

## Acceptance criteria

Capture panel open and closed at 390×844, 844×390 and 1594×608 with long labels. Reach last option without mouse and confirm action remains usable.

## Resources

- [Roblox · on-screen-containers](https://create.roblox.com/docs/ui/on-screen-containers)
- [Roblox · list-flex-layouts](https://create.roblox.com/docs/ui/list-flex-layouts)
- [Roblox · scrolling-frames](https://create.roblox.com/docs/ui/scrolling-frames)
- [Roblox · buttons](https://create.roblox.com/docs/ui/buttons)
