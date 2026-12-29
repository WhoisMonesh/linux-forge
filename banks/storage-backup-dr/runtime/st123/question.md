# [Post-Deploy Regression] mdadm RAID Array Config: mesh (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: mesh (mdadm)** (`ST123`).

- **Host / File:** `/etc/mdadm/conf.d/mesh.conf`
- **Expected baseline:** **`/dev/md/mesh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/mesh.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/mesh`** and confirm the configuration parses cleanly.
