# [Post-Deploy Regression] WireGuard VPN Tunnel Config for crown

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for crown** (`NW140`).

- **Host / File:** `/etc/wireguard/wg-crown.conf`
- **Expected baseline:** **`ListenPort = 51839`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-crown.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51839`** and confirm the configuration parses cleanly.
