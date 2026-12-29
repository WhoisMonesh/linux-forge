# [Staging Promotion Blocker] Dovecot Mailbox Config: mail (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: mail (dovecot)** (`ED121`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-mail.conf`
- **Validation check:** Expects **`namespace mail`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-mail.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
