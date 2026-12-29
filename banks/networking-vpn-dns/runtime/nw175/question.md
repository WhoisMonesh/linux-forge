# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for oasis

Release automation paused promotion for **WireGuard VPN Tunnel Config for oasis** (`NW175`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-oasis.conf`
- **Validation check:** Expects **`ListenPort = 51874`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-oasis.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
