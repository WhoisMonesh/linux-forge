# [Post-Deploy Regression] mdadm RAID Array Config: app (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: app (mdadm)** (`ST067`).

- **Host / File:** `/etc/mdadm/conf.d/app.conf`
- **Expected baseline:** **`/dev/md/app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/app.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/app`** and confirm the configuration parses cleanly.
