# [Post-Deploy Regression] nftables Firewall Table for comet

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for comet** (`NW258`).

- **Host / File:** `/etc/nftables.d/comet.nft`
- **Expected baseline:** **`table inet comet_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/comet.nft` without replacing the entire file with a stub.
- Restore **`table inet comet_filter`** and confirm the configuration parses cleanly.
