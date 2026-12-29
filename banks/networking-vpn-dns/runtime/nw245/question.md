# [Post-Deploy Regression] nftables Firewall Table for epsilon

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for epsilon** (`NW245`).

- **Host / File:** `/etc/nftables.d/epsilon.nft`
- **Expected baseline:** **`table inet epsilon_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/epsilon.nft` without replacing the entire file with a stub.
- Restore **`table inet epsilon_filter`** and confirm the configuration parses cleanly.
