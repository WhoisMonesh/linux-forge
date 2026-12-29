# [Staging Promotion Blocker] mdadm RAID Array Config: gw (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: gw (mdadm)** (`ST108`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/gw.conf`
- **Validation check:** Expects **`/dev/md/gw`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/gw.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
