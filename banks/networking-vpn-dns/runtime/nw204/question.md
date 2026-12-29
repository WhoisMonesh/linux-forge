# [Staging Promotion Blocker] Keepalived VRRP HA Block for ember

Release automation paused promotion for **Keepalived VRRP HA Block for ember** (`NW204`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/ember.conf`
- **Validation check:** Expects **`10.60.24.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/ember.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
