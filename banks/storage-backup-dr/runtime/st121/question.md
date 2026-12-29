# [Staging Promotion Blocker] mdadm RAID Array Config: mail (mdadm)

Release automation paused promotion for **mdadm RAID Array Config: mail (mdadm)** (`ST121`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/mdadm/conf.d/mail.conf`
- **Validation check:** Expects **`/dev/md/mail`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/mdadm/conf.d/mail.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
