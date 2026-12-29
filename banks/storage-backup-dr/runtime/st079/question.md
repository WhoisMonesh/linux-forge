# [Post-Deploy Regression] mdadm RAID Array Config: cart (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: cart (mdadm)** (`ST079`).

- **Host / File:** `/etc/mdadm/conf.d/cart.conf`
- **Expected baseline:** **`/dev/md/cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/cart.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/cart`** and confirm the configuration parses cleanly.
