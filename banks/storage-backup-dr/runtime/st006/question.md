# [Staging Promotion Blocker] ZFS Dataset Policy: arch (zfs)

Release automation paused promotion for **ZFS Dataset Policy: arch (zfs)** (`ST006`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/arch.conf`
- **Validation check:** Expects **`tank/arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/arch.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
