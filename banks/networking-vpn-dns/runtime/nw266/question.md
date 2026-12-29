# [Post-Deploy Regression] nftables Firewall Table for fiber

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for fiber** (`NW266`).

- **Host / File:** `/etc/nftables.d/fiber.nft`
- **Expected baseline:** **`table inet fiber_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/fiber.nft` without replacing the entire file with a stub.
- Restore **`table inet fiber_filter`** and confirm the configuration parses cleanly.
