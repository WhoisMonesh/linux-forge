# [Staging Promotion Blocker] Keepalived VRRP HA Block for carbon

Release automation paused promotion for **Keepalived VRRP HA Block for carbon** (`NW193`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/carbon.conf`
- **Validation check:** Expects **`10.60.13.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/carbon.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
