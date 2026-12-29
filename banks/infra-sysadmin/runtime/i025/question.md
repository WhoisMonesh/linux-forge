# [Staging Promotion Blocker] Add fstab EXT4 Mount Entry #05

Release automation paused promotion for **Add fstab EXT4 Mount Entry #05** (`I025`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/fstab.d/mount-05.conf`
- **Validation check:** Expects **`/mnt/store-05`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/fstab.d/mount-05.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
