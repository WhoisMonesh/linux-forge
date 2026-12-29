# [Staging Promotion Blocker] mdadm RAID Array Config: exp (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: exp (mdadm)** (`ST096`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/exp.conf`
- **Validation check:** Expects **`/dev/md/exp`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/exp.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
