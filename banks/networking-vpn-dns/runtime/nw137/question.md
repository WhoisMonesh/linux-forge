# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for cobalt

Release automation paused promotion for **WireGuard VPN Tunnel Config for cobalt** (`NW137`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-cobalt.conf`
- **Validation check:** Expects **`ListenPort = 51836`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-cobalt.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
