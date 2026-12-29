# [Staging Promotion Blocker] mdadm RAID Array Config: img (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: img (mdadm)** (`ST114`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/img.conf`
- **Validation check:** Expects **`/dev/md/img`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/img.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
