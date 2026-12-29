# [Post-Deploy Regression] ZFS Dataset Policy: hook (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: hook (zfs)** (`ST048`).

- **Host / File:** `/etc/zfs/conf.d/hook.conf`
- **Expected baseline:** **`tank/hook`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/hook.conf` without replacing the entire file with a stub.
- Restore **`tank/hook`** and confirm the configuration parses cleanly.
