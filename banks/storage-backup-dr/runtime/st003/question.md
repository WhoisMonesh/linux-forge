# [Staging Promotion Blocker] ZFS Dataset Policy: alert (zfs)

Release automation paused promotion for **ZFS Dataset Policy: alert (zfs)** (`ST003`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/alert.conf`
- **Validation check:** Expects **`tank/alert`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/alert.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
