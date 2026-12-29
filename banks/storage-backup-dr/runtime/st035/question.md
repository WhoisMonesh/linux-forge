# [Staging Promotion Blocker] ZFS Dataset Policy: fed (zfs)

Release automation paused promotion for **ZFS Dataset Policy: fed (zfs)** (`ST035`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/zfs/conf.d/fed.conf`
- **Validation check:** Expects **`tank/fed`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/zfs/conf.d/fed.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
