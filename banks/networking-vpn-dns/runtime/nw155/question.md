# [Post-Deploy Regression] WireGuard VPN Tunnel Config for horizon

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for horizon** (`NW155`).

- **Host / File:** `/etc/wireguard/wg-horizon.conf`
- **Expected baseline:** **`ListenPort = 51854`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-horizon.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51854`** and confirm the configuration parses cleanly.
