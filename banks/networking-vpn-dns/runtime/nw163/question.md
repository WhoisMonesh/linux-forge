# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for legacy

Release automation paused promotion for **WireGuard VPN Tunnel Config for legacy** (`NW163`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-legacy.conf`
- **Validation check:** Expects **`ListenPort = 51862`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-legacy.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
