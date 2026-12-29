# [Staging Promotion Blocker] Keepalived VRRP HA Block for horizon

Release automation paused promotion for **Keepalived VRRP HA Block for horizon** (`NW215`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/horizon.conf`
- **Validation check:** Expects **`10.60.35.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/horizon.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
