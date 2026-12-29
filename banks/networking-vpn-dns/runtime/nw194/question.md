# [Post-Deploy Regression] Keepalived VRRP HA Block for cedar

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for cedar** (`NW194`).

- **Host / File:** `/etc/keepalived/conf.d/cedar.conf`
- **Expected baseline:** **`10.60.14.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/cedar.conf` without replacing the entire file with a stub.
- Restore **`10.60.14.254`** and confirm the configuration parses cleanly.
