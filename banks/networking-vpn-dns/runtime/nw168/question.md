# [Post-Deploy Regression] WireGuard VPN Tunnel Config for mercury

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for mercury** (`NW168`).

- **Host / File:** `/etc/wireguard/wg-mercury.conf`
- **Expected baseline:** **`ListenPort = 51867`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-mercury.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51867`** and confirm the configuration parses cleanly.
