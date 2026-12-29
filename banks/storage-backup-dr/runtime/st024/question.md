# [Staging Promotion Blocker] ZFS Dataset Policy: core (zfs)

Release automation paused promotion for **ZFS Dataset Policy: core (zfs)** (`ST024`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/core.conf`
- **Validation check:** Expects **`tank/core`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/core.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
