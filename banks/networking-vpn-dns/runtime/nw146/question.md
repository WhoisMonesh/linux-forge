# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for fiber

Release automation paused promotion for **WireGuard VPN Tunnel Config for fiber** (`NW146`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-fiber.conf`
- **Validation check:** Expects **`ListenPort = 51845`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-fiber.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
