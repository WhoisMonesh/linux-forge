# [Staging Promotion Blocker] mdadm RAID Array Config: evt (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: evt (mdadm)** (`ST095`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/evt.conf`
- **Validation check:** Expects **`/dev/md/evt`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/evt.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
