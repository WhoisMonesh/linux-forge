# [Post-Deploy Regression] WireGuard VPN Tunnel Config for comet

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for comet** (`NW138`).

- **Host / File:** `/etc/wireguard/wg-comet.conf`
- **Expected baseline:** **`ListenPort = 51837`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-comet.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51837`** and confirm the configuration parses cleanly.
