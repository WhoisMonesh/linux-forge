# [Staging Promotion Blocker] mdadm RAID Array Config: cms (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: cms (mdadm)** (`ST085`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/cms.conf`
- **Validation check:** Expects **`/dev/md/cms`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/cms.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
