# [Post-Deploy Regression] WireGuard VPN Tunnel Config for oxide

Following the latest release window, canary verification caught a regression on **WireGuard VPN Tunnel Config for oxide** (`NW179`).

- **Host / File:** `/etc/wireguard/wg-oxide.conf`
- **Expected baseline:** **`ListenPort = 51878`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/wireguard/wg-oxide.conf` without replacing the entire file with a stub.
- Restore **`ListenPort = 51878`** and confirm the configuration parses cleanly.
