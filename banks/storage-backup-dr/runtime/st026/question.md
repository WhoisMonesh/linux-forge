# [Post-Deploy Regression] ZFS Dataset Policy: cron (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: cron (zfs)** (`ST026`).

- **Host / File:** `/etc/zfs/conf.d/cron.conf`
- **Expected baseline:** **`tank/cron`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/cron.conf` without replacing the entire file with a stub.
- Restore **`tank/cron`** and confirm the configuration parses cleanly.
