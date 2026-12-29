# [Post-Deploy Regression] WireGuard VPN Tunnel Config for beacon

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for beacon** (`NW131`).

- **Host / File:** `/etc/wireguard/wg-beacon.conf`
- **Expected baseline:** **`ListenPort = 51830`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-beacon.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51830`** and confirm the configuration parses cleanly.
