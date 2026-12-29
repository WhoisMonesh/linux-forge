# [Post-Deploy Regression] mdadm RAID Array Config: idx (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: idx (mdadm)** (`ST113`).

- **Host / File:** `/etc/mdadm/conf.d/idx.conf`
- **Expected baseline:** **`/dev/md/idx`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/idx.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/idx`** and confirm the configuration parses cleanly.
