# [Post-Deploy Regression] Keepalived VRRP HA Block for cobalt

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for cobalt** (`NW197`).

- **Host / File:** `/etc/keepalived/conf.d/cobalt.conf`
- **Expected baseline:** **`10.60.17.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/cobalt.conf` without replacing the entire file with a stub.
- Restore **`10.60.17.254`** and confirm the configuration parses cleanly.
