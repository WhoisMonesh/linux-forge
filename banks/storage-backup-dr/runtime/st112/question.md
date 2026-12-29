# [Staging Promotion Blocker] mdadm RAID Array Config: iam (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: iam (mdadm)** (`ST112`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/iam.conf`
- **Validation check:** Expects **`/dev/md/iam`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/iam.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
