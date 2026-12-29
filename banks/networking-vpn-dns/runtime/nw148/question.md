# [Post-Deploy Regression] WireGuard VPN Tunnel Config for forge

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for forge** (`NW148`).

- **Host / File:** `/etc/wireguard/wg-forge.conf`
- **Expected baseline:** **`ListenPort = 51847`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-forge.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51847`** and confirm the configuration parses cleanly.
