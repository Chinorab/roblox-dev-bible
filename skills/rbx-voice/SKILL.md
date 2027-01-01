---
name: rbx-voice
description: "Distinguish microphone permission, voice eligibility and in-game spatial routing."
---

# Diagnose voice chat without blocking play

> "The microphone icon appears but my teammate cannot hear me."

## Workflow

1. Separate account eligibility, operating system permission, experience communication settings, place-specific configuration and audio routing.
2. On the client, wrap the call to IsVoiceEnabledForUserIdAsync for the local user in pcall. Distinguish a negative result from an error that leaves eligibility unknown. Do not collect personal verification documents.
3. If eligible, check the selected microphone, mute status and distance with a willing partner. For custom graphs, inspect input and listening routes and cleanup when teams change.
4. Keep non-voice progression available via preset team signals or readable objectives. Respect Roblox communication permissions and do not force activation.

**Pitfall:** Available status proves neither correct microphone selection nor audibility at distance.

## Acceptance criteria

Record observations from both ends for eligible, unavailable and network error cases. No voice recording needed; state what cannot be checked solo.

## Resources

- [Roblox · voice-chat](https://create.roblox.com/docs/chat/voice-chat)
- [Roblox · VoiceChatService](https://create.roblox.com/docs/reference/engine/classes/VoiceChatService)
