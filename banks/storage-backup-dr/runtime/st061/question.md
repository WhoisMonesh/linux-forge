# [Post-Deploy Regression] ZFS Dataset Policy: mesh (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: mesh (zfs)** (`ST061`).

- **Host / File:** `/etc/zfs/conf.d/mesh.conf`
- **Expected baseline:** **`tank/mesh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/mesh.conf` without replacing the entire file with a stub.
- Restore **`tank/mesh`** and confirm the configuration parses cleanly.
