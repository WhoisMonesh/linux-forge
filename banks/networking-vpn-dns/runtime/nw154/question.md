# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for helix

Release automation paused promotion for **WireGuard VPN Tunnel Config for helix** (`NW154`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-helix.conf`
- **Validation check:** Expects **`ListenPort = 51853`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-helix.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
