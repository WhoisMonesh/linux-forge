# [Post-Deploy Regression] WireGuard VPN Tunnel Config for gamma

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for gamma** (`NW123`).

- **Host / File:** `/etc/wireguard/wg-gamma.conf`
- **Expected baseline:** **`ListenPort = 51822`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-gamma.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51822`** and confirm the configuration parses cleanly.
