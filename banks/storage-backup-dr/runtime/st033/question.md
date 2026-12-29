# [Staging Promotion Blocker] ZFS Dataset Policy: evt (zfs)

Release automation paused promotion for **ZFS Dataset Policy: evt (zfs)** (`ST033`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/evt.conf`
- **Validation check:** Expects **`tank/evt`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/evt.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
