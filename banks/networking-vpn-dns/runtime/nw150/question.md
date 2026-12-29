# [Post-Deploy Regression] WireGuard VPN Tunnel Config for fusion

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for fusion** (`NW150`).

- **Host / File:** `/etc/wireguard/wg-fusion.conf`
- **Expected baseline:** **`ListenPort = 51849`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-fusion.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51849`** and confirm the configuration parses cleanly.
