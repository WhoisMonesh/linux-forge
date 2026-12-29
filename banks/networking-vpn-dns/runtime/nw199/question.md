# [Staging Promotion Blocker] Keepalived VRRP HA Block for core

Release automation paused promotion for **Keepalived VRRP HA Block for core** (`NW199`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/core.conf`
- **Validation check:** Expects **`10.60.19.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/core.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
