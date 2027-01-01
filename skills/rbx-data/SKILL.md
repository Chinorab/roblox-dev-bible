---
name: rbx-data
description: "Design versioned profiles, recover from DataStore failures and avoid concurrent data loss."
---

# Migrate saves without overwriting them

> "Old profiles store gold; new ones use coins."

## Workflow

1. Use an isolated test experience with fictional profiles; do not enable Studio access to production data. Assign stable keys per UserId and version each value.
2. Distinguish a missing record from a failed read. On error, block writes and limit retries. Validate the data before calling Upgrade; abort on unknown versions.
3. Inside UpdateAsync, apply a pure transformation to the latest value without yielding or external rewards. Preserve metadata and associated UserIds if used. Replayed operations need a stable ID or revision.
4. Decide how to handle concurrent sessions before saving. Use either an exclusive writer with an expiring lease or a defined merge strategy. Stagger saves, handle errors with pcall and bound shutdown attempts.

**Pitfall:** UpdateAsync cannot reconcile stale cached copies if its callback blindly replaces current value.

## Acceptance criteria

Test absent, v1, v2, future version and read outage. Apply migration twice: identical balance, other fields preserved, no blank write after failure. Demonstrate restoring test sample.

## Resources

- [Roblox · data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
- [Roblox · best-practices](https://create.roblox.com/docs/cloud-services/data-stores/best-practices)
- [Roblox · versioning-listing-and-caching](https://create.roblox.com/docs/cloud-services/data-stores/versioning-listing-and-caching)
- [Adaptable Luau module](scripts/Upgrade.luau)
