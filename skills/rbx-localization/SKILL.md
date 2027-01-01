---
name: rbx-localization
description: "Prepare Roblox UI for dynamically translated text and longer languages."
---

# Translate without breaking placeholders

> "Victory text fits in English but breaks in French."

## Workflow

1. Inventory dynamic phrases, proper names and text embedded in images. Choose one stable key per meaning and give translators context. Prefer parameterized phrases to concatenated fragments.
2. On the client, request a translator inside a protected call. Provide readable source text while waiting for a response and if the request fails; never expose only a key on the exit button.
3. Use Translator:FormatByKey with named arguments. Test necessary singular and plural forms. Avoid auto-translating already formatted text twice.
4. Measure containers after translation. Expand or wrap rows rather than pushing essential controls behind a fixed element.

**Pitfall:** Parameter order differs by language; do not prepend a number to a translated fragment.

## Acceptance criteria

Provide renders for 0, 1 and 12 objects, missing translation and long display name. Reopen if translator arrives late.

## Resources

- [Roblox · localize-with-scripting](https://create.roblox.com/docs/production/localization/localize-with-scripting)
- [Roblox · translate-dynamic-content](https://create.roblox.com/docs/production/localization/translate-dynamic-content)
