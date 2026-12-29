# [Post-Deploy Regression] WireGuard VPN Tunnel Config for orbit

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for orbit** (`NW177`).

- **Host / File:** `/etc/wireguard/wg-orbit.conf`
- **Expected baseline:** **`ListenPort = 51876`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-orbit.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51876`** and confirm the configuration parses cleanly.
