# [Post-Deploy Regression] Keepalived VRRP HA Block for iron

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for iron** (`NW216`).

- **Host / File:** `/etc/keepalived/conf.d/iron.conf`
- **Expected baseline:** **`10.60.36.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/iron.conf` without replacing the entire file with a stub.
- Restore **`10.60.36.254`** and confirm the configuration parses cleanly.
