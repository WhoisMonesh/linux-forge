# [Post-Deploy Regression] Keepalived VRRP HA Block for granite

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for granite** (`NW212`).

- **Host / File:** `/etc/keepalived/conf.d/granite.conf`
- **Expected baseline:** **`10.60.32.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/granite.conf` without replacing the entire file with a stub.
- Restore **`10.60.32.254`** and confirm the configuration parses cleanly.
