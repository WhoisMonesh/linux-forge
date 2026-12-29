# [Post-Deploy Regression] mdadm RAID Array Config: calc (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: calc (mdadm)** (`ST078`).

- **Host / File:** `/etc/mdadm/conf.d/calc.conf`
- **Expected baseline:** **`/dev/md/calc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/calc.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/calc`** and confirm the configuration parses cleanly.
