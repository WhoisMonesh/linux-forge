# [Post-Deploy Regression] Keepalived VRRP HA Block for echo

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for echo** (`NW202`).

- **Host / File:** `/etc/keepalived/conf.d/echo.conf`
- **Expected baseline:** **`10.60.22.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/echo.conf` without replacing the entire file with a stub.
- Restore **`10.60.22.254`** and confirm the configuration parses cleanly.
