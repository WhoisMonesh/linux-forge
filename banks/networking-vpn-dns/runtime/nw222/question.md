# [Post-Deploy Regression] Keepalived VRRP HA Block for lattice

Following the latest release window, canary verification caught a regression on **Keepalived VRRP HA Block for lattice** (`NW222`).

- **Host / File:** `/etc/keepalived/conf.d/lattice.conf`
- **Expected baseline:** **`10.60.42.254`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keepalived/conf.d/lattice.conf` without replacing the entire file with a stub.
- Restore **`10.60.42.254`** and confirm the configuration parses cleanly.
