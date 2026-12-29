# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for cedar

Release automation paused promotion for **WireGuard VPN Tunnel Config for cedar** (`NW134`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-cedar.conf`
- **Validation check:** Expects **`ListenPort = 51833`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-cedar.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
