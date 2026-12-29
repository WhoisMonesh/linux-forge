# [Staging Promotion Blocker] mdadm RAID Array Config: blob (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: blob (mdadm)** (`ST074`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/blob.conf`
- **Validation check:** Expects **`/dev/md/blob`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/blob.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
