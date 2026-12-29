# [Post-Deploy Regression] ZFS Dataset Policy: fw (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: fw (zfs)** (`ST041`).

- **Host / File:** `/etc/zfs/conf.d/fw.conf`
- **Expected baseline:** **`tank/fw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/fw.conf` without replacing the entire file with a stub.
- Restore **`tank/fw`** and confirm the configuration parses cleanly.
