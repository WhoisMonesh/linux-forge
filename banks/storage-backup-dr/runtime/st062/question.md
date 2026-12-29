# [Staging Promotion Blocker] ZFS Dataset Policy: meta (zfs)

Release automation paused promotion for **ZFS Dataset Policy: meta (zfs)** (`ST062`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/meta.conf`
- **Validation check:** Expects **`tank/meta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/meta.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
