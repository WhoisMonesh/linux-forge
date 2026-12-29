# [Post-Deploy Regression] WireGuard VPN Tunnel Config for frost

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for frost** (`NW149`).

- **Host / File:** `/etc/wireguard/wg-frost.conf`
- **Expected baseline:** **`ListenPort = 51848`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-frost.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51848`** and confirm the configuration parses cleanly.
