# The Roblox Learn workshop

**Start with a problem.** Unzip the repository and open `sources/Explorer.html` in a browser. You can read the skills and code without a connection or installation. Videos and external references require internet access. On GitHub, use the links below instead of the HTML source view.

| Start here | What you get |
|---|---|
| [Video workshops](workshops.md) | A timestamp, a technique, a test to try, a skill and an API reference per workshop. |
| [Video directory](videos.md) | Titles and YouTube links. A listing without a timestamp is a lead, not a completed lesson. |
| [Documentation and API data](docs.json) | A local index for looking up a member such as `GetMarkerReachedSignal`, a type or a topic. |
| [Field test](field-test.md) | Nine checks for a campsite prototype, from bridge collisions to balancing wind noise. |

### How to read the explorer

**Skills** are instructions for a developer or coding assistant, each with a way to verify the result. **Workshops** turn a captioned passage into a proposed experiment. **Videos** includes the entire catalog, including entries with workshops. **Guides**, **API** and **Cloud** lead to official references. Search uses the local index, not the full text of every source. **Copy agent prompt** puts the selected skill and its example code on the clipboard, or selects them for manual copying. It never sends your files to a service.

### Scope and provenance

Snapshot: January 1, 2027. Sources: [Roblox Learn](https://create.roblox.com/docs), [More](https://create.roblox.com/docs/learn/more) and the [December 31 revision of Roblox/creator-docs](https://github.com/Roblox/creator-docs/tree/589c6d4227f1c89145ba8735f279362ae51233cc/content/en-us).

- **1,051 Markdown files** scanned for titles, paths and references to engine types. This count includes fragments as well as standalone pages.
- **1,233 engine YAML files** parsed for classes, types, enums, libraries and globals. A search result is not proof of API permissions or runtime availability. Check the official reference before using it.
- **111 Open Cloud entries** from the [Cloud index](https://create.roblox.com/docs/cloud/llms.txt). These are links, not live API tests. Never embed credentials in client code.
- **339 distinct videos** from the union of Learn and More (140 IDs) and the [official catalog](https://github.com/Roblox/creator-docs/blob/589c6d4227f1c89145ba8735f279362ae51233cc/content/en-us/learn/videos.json) (338 IDs). This inventory does not include every embedded clip across the documentation or the entire YouTube channel.
- **40 initial workshops** based on selected captioned passages, some automatically transcribed. This is not an end-to-end viewing of every video or a manual review of every document. Check actions shown only on screen, technical names and beta features. The exercises and sample code are independent work. No full videos or transcripts are bundled.

### Maintaining the index

1. Check the date and source URL. For API changes, compare the [engine index](https://create.roblox.com/docs/reference/engine/llms.txt) and the [general index](https://create.roblox.com/docs/llms.txt). Rows in `docs.json` contain category, title, URL, keywords or members, source path and the first 16 hex characters of the LF-normalized UTF-8 text’s SHA-256 digest (blank for Cloud).
2. To add a workshop, find the video ID in `videos.json`. Append an object to `notes.json` with `id`, `t` (seconds), `api`, `title`, `idea`, `test` and `skill` (directory name without the `rbx-` prefix). A title alone is not enough to write a lesson.
3. From the repository root, run `python sources/build.py` and `python tools/bible.py check`. The first command rebuilds the explorer and both Markdown directories offline. It does not update remote sources. The second validates skill structure and cross-references. Test runtime behavior separately in Studio.

### Source credit

The documentation titles, identifiers and inventory metadata in this index were selected and reorganized from [Roblox Creator Documentation](https://github.com/Roblox/creator-docs/tree/589c6d4227f1c89145ba8735f279362ae51233cc) by Roblox and its contributors. Roblox provides its documentation prose under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and its own code samples under [its MIT license](https://github.com/Roblox/creator-docs/blob/589c6d4227f1c89145ba8735f279362ae51233cc/LICENSE-CODE). The search categories, skill cross-references, workshop exercises and tests are additions. Linked videos belong to their respective creators. No endorsement by Roblox is implied.
