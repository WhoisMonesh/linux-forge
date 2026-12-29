# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for carbon

Release automation paused promotion for **WireGuard VPN Tunnel Config for carbon** (`NW133`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-carbon.conf`
- **Validation check:** Expects **`ListenPort = 51832`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-carbon.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
