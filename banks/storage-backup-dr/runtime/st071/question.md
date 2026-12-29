# [Staging Promotion Blocker] mdadm RAID Array Config: bak (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: bak (mdadm)** (`ST071`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/bak.conf`
- **Validation check:** Expects **`/dev/md/bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/bak.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
