# [Staging Promotion Blocker] ZFS Dataset Policy: ing (zfs)

Release automation paused promotion for **ZFS Dataset Policy: ing (zfs)** (`ST053`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/ing.conf`
- **Validation check:** Expects **`tank/ing`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/ing.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
