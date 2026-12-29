# [Staging Promotion Blocker] WireGuard VPN Tunnel Config for mesh

Release automation paused promotion for **WireGuard VPN Tunnel Config for mesh** (`NW169`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/wireguard/wg-mesh.conf`
- **Validation check:** Expects **`ListenPort = 51868`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/wireguard/wg-mesh.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
