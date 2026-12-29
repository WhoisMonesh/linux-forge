# [Post-Deploy Regression] ZFS Dataset Policy: bill (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: bill (zfs)** (`ST011`).

- **Host / File:** `/etc/zfs/conf.d/bill.conf`
- **Expected baseline:** **`tank/bill`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/bill.conf` without replacing the entire file with a stub.
- Restore **`tank/bill`** and confirm the configuration parses cleanly.
