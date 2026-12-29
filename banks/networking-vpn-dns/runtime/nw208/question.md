# [Staging Promotion Blocker] Keepalived VRRP HA Block for forge

Release automation paused promotion for **Keepalived VRRP HA Block for forge** (`NW208`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/forge.conf`
- **Validation check:** Expects **`10.60.28.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/forge.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
