# [Staging Promotion Blocker] mdadm RAID Array Config: git (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: git (mdadm)** (`ST105`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/git.conf`
- **Validation check:** Expects **`/dev/md/git`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/git.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
