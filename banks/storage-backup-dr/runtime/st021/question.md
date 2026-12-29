# [Post-Deploy Regression] ZFS Dataset Policy: ci (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: ci (zfs)** (`ST021`).

- **Host / File:** `/etc/zfs/conf.d/ci.conf`
- **Expected baseline:** **`tank/ci`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/ci.conf` without replacing the entire file with a stub.
- Restore **`tank/ci`** and confirm the configuration parses cleanly.
