# [Post-Deploy Regression] Keepalived VRRP HA Block for jet

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for jet** (`NW218`).

- **Host / File:** `/etc/keepalived/conf.d/jet.conf`
- **Expected baseline:** **`10.60.38.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/jet.conf` without replacing the entire file with a stub.
- Restore **`10.60.38.254`** and confirm the configuration parses cleanly.
