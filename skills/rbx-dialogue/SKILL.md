---
name: rbx-dialogue
description: "Design localizable NPC dialogue with cancellation and no duplicate rewards."
---

# Build interruptible dialogue

> "Skip the text without accidentally choosing a response."

## Workflow

1. Represent nodes by identifier, localization key and allowed transitions. Validate missing destinations, reachable exits and intentional cycles before rendering.
2. Start a session from the NPC. Validate access, distance and progression on server at entry and each meaningful choice. Client sends only choice ID.
3. Assign the entire line to a TextLabel. Reveal via MaxVisibleGraphemes instead of slicing bytes. First activation completes phrase; next activation selects response.
4. When the player walks away, dies or closes the dialogue, invalidate the session and cancel text tasks. Restore camera and input. Rewards depend on one server transition.

**Pitfall:** Byte length of UTF-8 is not a character count.

## Acceptance criteria

Test 'Café ⭐', a phrase with markup, two rapid clicks and an NPC that disappears mid-sentence. No stale choice or duplicate reward.

## Resources

- [Roblox · proximity-prompts](https://create.roblox.com/docs/ui/proximity-prompts)
- [Roblox · rich-text](https://create.roblox.com/docs/ui/rich-text)
- [Roblox · TextLabel](https://create.roblox.com/docs/reference/engine/classes/TextLabel)
- [Roblox video · 4:02](https://www.youtube.com/watch?v=oemMqSgj7pw&t=242s)
