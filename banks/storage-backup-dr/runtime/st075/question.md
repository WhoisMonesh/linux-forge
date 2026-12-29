# [Post-Deploy Regression] mdadm RAID Array Config: boot (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: boot (mdadm)** (`ST075`).

- **Host / File:** `/etc/mdadm/conf.d/boot.conf`
- **Expected baseline:** **`/dev/md/boot`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/boot.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/boot`** and confirm the configuration parses cleanly.
