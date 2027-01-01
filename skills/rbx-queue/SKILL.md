---
name: rbx-queue
description: "Use a temporary MemoryStoreQueue resilient to duplicate delivery, departures and retries."
---

# Distribute work across servers

> "A server disappearing should not leave a group request stuck."

## Workflow

1. Confirm work can expire. Exclude durable balances and receipts. Name a queue by environment and protocol version to isolate tests.
2. Associate each request with a unique ID, deadline and minimal payload. Set an expiry time for the request. Separately, choose an invisibility timeout longer than normal processing.
3. In the prototype, read one item at a time. Confirm the group still exists and reserve the job by its unique ID before applying changes. Call RemoveAsync with the read ID only after success or permanent rejection.
4. If the server stops before removal, handle the next delivery without applying the effect twice. Back off transient errors and measure queue age without busy polling.

**Pitfall:** The read batch ID is for removal, not a substitute for each work item's business ID.

## Acceptance criteria

Test three cases: a crash after the read, a crash after applying the effect and an expired request. Expect retry, deduplication and no assignment respectively. Report chosen timeouts and abandoned work handling.

## Resources

- [Roblox · queue](https://create.roblox.com/docs/cloud-services/memory-stores/queue)
- [Roblox · best-practices](https://create.roblox.com/docs/cloud-services/memory-stores/best-practices)
- [Roblox · data-stores-vs-memory-stores](https://create.roblox.com/docs/cloud-services/data-stores-vs-memory-stores)
