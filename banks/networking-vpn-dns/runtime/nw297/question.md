# [Post-Deploy Regression] nftables Firewall Table for orbit

Following the latest release window, canary verification caught a regression on **nftables Firewall Table for orbit** (`NW297`).

- **Host / File:** `/etc/nftables.d/orbit.nft`
- **Expected baseline:** **`table inet orbit_filter`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/nftables.d/orbit.nft` without replacing the entire file with a stub.
- Restore **`table inet orbit_filter`** and confirm the configuration parses cleanly.
