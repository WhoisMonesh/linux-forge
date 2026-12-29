# [Post-Deploy Regression] ZFS Dataset Policy: cert (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: cert (zfs)** (`ST019`).

- **Host / File:** `/etc/zfs/conf.d/cert.conf`
- **Expected baseline:** **`tank/cert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/cert.conf` without replacing the entire file with a stub.
- Restore **`tank/cert`** and confirm the configuration parses cleanly.
