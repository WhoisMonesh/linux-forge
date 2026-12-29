# [Staging Promotion Blocker] mdadm RAID Array Config: cron (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: cron (mdadm)** (`ST088`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/cron.conf`
- **Validation check:** Expects **`/dev/md/cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/cron.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
