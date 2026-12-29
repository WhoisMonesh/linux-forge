# [Post-Deploy Regression] Keepalived VRRP HA Block for comet

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for comet** (`NW198`).

- **Host / File:** `/etc/keepalived/conf.d/comet.conf`
- **Expected baseline:** **`10.60.18.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/comet.conf` without replacing the entire file with a stub.
- Restore **`10.60.18.254`** and confirm the configuration parses cleanly.
