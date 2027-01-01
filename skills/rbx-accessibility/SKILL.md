---
name: rbx-accessibility
description: "Make cues readable without sound or color alone and accommodate reduced motion, larger text and reduced transparency."
---

# Respect player accessibility preferences

> "When muted, I cannot tell that the bridge will open."

## Workflow

1. Inventory essential information. Give each audio cue a visual counterpart; pair states indicated by color with words or icons.
2. On the client, read GuiService.ReducedMotionEnabled, PreferredTransparency and PreferredTextSize, listening for changes. Preserve original design values to avoid compounding transparency.
3. Replace large motion with immediate transitions in reduced-motion mode. Run identical completion logic even when no tween plays.
4. Test long text with wrapping and automatic height. Avoid TextScaled on paragraphs that should obey preferred text size; reposition controls rather than shrinking unreadably.

**Pitfall:** Using animation itself to drive the action can make controls inactive with reduced motion.

## Acceptance criteria

With the audio muted, grayscale on and the largest text size selected, a tester should be able to identify the state of the bridge and the next action. Change preferences mid-transition, then restore them.

## Resources

- [Roblox · accessibility](https://create.roblox.com/docs/production/publishing/accessibility)
- [Roblox · size-modifiers](https://create.roblox.com/docs/ui/size-modifiers)
