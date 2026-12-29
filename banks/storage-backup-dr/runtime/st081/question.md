# [Post-Deploy Regression] mdadm RAID Array Config: cert (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: cert (mdadm)** (`ST081`).

- **Host / File:** `/etc/mdadm/conf.d/cert.conf`
- **Expected baseline:** **`/dev/md/cert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/cert.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/cert`** and confirm the configuration parses cleanly.
