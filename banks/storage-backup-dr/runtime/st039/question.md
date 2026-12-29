# [Post-Deploy Regression] ZFS Dataset Policy: flow (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: flow (zfs)** (`ST039`).

- **Host / File:** `/etc/zfs/conf.d/flow.conf`
- **Expected baseline:** **`tank/flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/flow.conf` without replacing the entire file with a stub.
- Restore **`tank/flow`** and confirm the configuration parses cleanly.
