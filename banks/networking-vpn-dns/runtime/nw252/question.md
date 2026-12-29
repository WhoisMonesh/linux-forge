# [Post-Deploy Regression] nftables Firewall Table for bridge

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for bridge** (`NW252`).

- **Host / File:** `/etc/nftables.d/bridge.nft`
- **Expected baseline:** **`table inet bridge_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/bridge.nft` without replacing the entire file with a stub.
- Restore **`table inet bridge_filter`** and confirm the configuration parses cleanly.
