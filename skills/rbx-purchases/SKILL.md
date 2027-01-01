---
name: rbx-purchases
description: "Process developer product receipts via ProcessReceipt without duplicate credit after retries or server shutdown."
---

# Grant a purchase exactly once

> "Retrying one receipt must not grant coins twice."

## Workflow

1. Separate consumable products from permanent passes. Define one server ProcessReceipt handler and ProductId-to-quantity registry. Ignore client-provided amounts.
2. In a test data store, update the profile and PurchaseId in one atomic write. Grant(profile, receiptId, units) demonstrates a pure transformation; prevent concurrent saves from stale cache.
3. Return PurchaseGranted only after durable confirmation, even for previously processed receipts. On error or an unknown product, return NotProcessedYet and flag the issue without logging sensitive receipt contents.
4. Sync the displayed balance after confirmation. Before launch, plan how to store processed IDs durably within the storage budget. The example’s seen dictionary grows indefinitely.

**Pitfall:** PromptProductPurchaseFinished signals closing a prompt, not proof of granting.

## Acceptance criteria

Without buying, inject the same test receipt into concurrent handlers and simulate failure after write before acknowledgment. Final balance increments once. Two distinct receipts of one product count twice.

## Resources

- [Roblox · developer-products](https://create.roblox.com/docs/production/monetization/developer-products)
- [Roblox · MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService)
- [Roblox · data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
- [Adaptable Luau module](scripts/Grant.luau)
