# [Post-Deploy Regression] Keepalived VRRP HA Block for glide

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for glide** (`NW211`).

- **Host / File:** `/etc/keepalived/conf.d/glide.conf`
- **Expected baseline:** **`10.60.31.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/glide.conf` without replacing the entire file with a stub.
- Restore **`10.60.31.254`** and confirm the configuration parses cleanly.
