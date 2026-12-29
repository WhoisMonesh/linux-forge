# [Staging Promotion Blocker] Keepalived VRRP HA Block for edge

Release automation paused promotion for **Keepalived VRRP HA Block for edge** (`NW203`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/edge.conf`
- **Validation check:** Expects **`10.60.23.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/edge.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
