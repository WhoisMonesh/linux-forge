# [Staging Promotion Blocker] Keepalived VRRP HA Block for kernel

Release automation paused promotion for **Keepalived VRRP HA Block for kernel** (`NW219`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keepalived/conf.d/kernel.conf`
- **Validation check:** Expects **`10.60.39.254`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keepalived/conf.d/kernel.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
