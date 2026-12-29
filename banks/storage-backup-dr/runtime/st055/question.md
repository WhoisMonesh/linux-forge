# [Staging Promotion Blocker] ZFS Dataset Policy: job (zfs)

Release automation paused promotion for **ZFS Dataset Policy: job (zfs)** (`ST055`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/job.conf`
- **Validation check:** Expects **`tank/job`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/job.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
