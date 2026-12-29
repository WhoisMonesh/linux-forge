# [Post-Deploy Regression] mdadm RAID Array Config: auth (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: auth (mdadm)** (`ST069`).

- **Host / File:** `/etc/mdadm/conf.d/auth.conf`
- **Expected baseline:** **`/dev/md/auth`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/auth.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/auth`** and confirm the configuration parses cleanly.
