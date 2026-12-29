# [Staging Promotion Blocker] mdadm RAID Array Config: hook (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: hook (mdadm)** (`ST110`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/hook.conf`
- **Validation check:** Expects **`/dev/md/hook`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/hook.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
