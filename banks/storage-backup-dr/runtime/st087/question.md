# [Post-Deploy Regression] mdadm RAID Array Config: crm (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: crm (mdadm)** (`ST087`).

- **Host / File:** `/etc/mdadm/conf.d/crm.conf`
- **Expected baseline:** **`/dev/md/crm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/crm.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/crm`** and confirm the configuration parses cleanly.
