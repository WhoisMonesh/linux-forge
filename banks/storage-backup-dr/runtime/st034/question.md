# [Post-Deploy Regression] ZFS Dataset Policy: exp (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: exp (zfs)** (`ST034`).

- **Host / File:** `/etc/zfs/conf.d/exp.conf`
- **Expected baseline:** **`tank/exp`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/exp.conf` without replacing the entire file with a stub.
- Restore **`tank/exp`** and confirm the configuration parses cleanly.
