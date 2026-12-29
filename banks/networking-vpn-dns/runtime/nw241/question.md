# [Post-Deploy Regression] nftables Firewall Table for alpha

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for alpha** (`NW241`).

- **Host / File:** `/etc/nftables.d/alpha.nft`
- **Expected baseline:** **`table inet alpha_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/alpha.nft` without replacing the entire file with a stub.
- Restore **`table inet alpha_filter`** and confirm the configuration parses cleanly.
