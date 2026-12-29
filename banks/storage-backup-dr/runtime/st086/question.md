# [Staging Promotion Blocker] mdadm RAID Array Config: core (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: core (mdadm)** (`ST086`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/core.conf`
- **Validation check:** Expects **`/dev/md/core`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/core.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
