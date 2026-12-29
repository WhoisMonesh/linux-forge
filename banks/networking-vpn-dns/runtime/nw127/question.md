# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for theta

Release automation paused promotion for **WireGuard VPN Tunnel Config for theta** (`NW127`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-theta.conf`
- **Validation check:** Expects **`ListenPort = 51826`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-theta.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
