# [Staging Promotion Blocker] Dovecot Mailbox Config: cms (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: cms (dovecot)** (`ED085`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-cms.conf`
- **Validation check:** Expects **`namespace cms`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-cms.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
