# [Post-Deploy Regression] nftables Firewall Table for node

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for node** (`NW293`).

- **Host / File:** `/etc/nftables.d/node.nft`
- **Expected baseline:** **`table inet node_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/node.nft` without replacing the entire file with a stub.
- Restore **`table inet node_filter`** and confirm the configuration parses cleanly.
