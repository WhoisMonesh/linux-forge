# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for bridge

Release automation paused promotion for **WireGuard VPN Tunnel Config for bridge** (`NW132`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-bridge.conf`
- **Validation check:** Expects **`ListenPort = 51831`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-bridge.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
