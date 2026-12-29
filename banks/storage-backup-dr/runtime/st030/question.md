# [Staging Promotion Blocker] ZFS Dataset Policy: docs (zfs)

Release automation paused promotion for **ZFS Dataset Policy: docs (zfs)** (`ST030`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/docs.conf`
- **Validation check:** Expects **`tank/docs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/docs.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
