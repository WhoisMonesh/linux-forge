# [Post-Deploy Regression] WireGuard VPN Tunnel Config for jade

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for jade** (`NW157`).

- **Host / File:** `/etc/wireguard/wg-jade.conf`
- **Expected baseline:** **`ListenPort = 51856`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-jade.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51856`** and confirm the configuration parses cleanly.
