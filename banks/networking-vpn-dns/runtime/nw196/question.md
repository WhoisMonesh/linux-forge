# [Staging Promotion Blocker] Keepalived VRRP HA Block for cloud

Release automation paused promotion for **Keepalived VRRP HA Block for cloud** (`NW196`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/cloud.conf`
- **Validation check:** Expects **`10.60.16.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/cloud.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
