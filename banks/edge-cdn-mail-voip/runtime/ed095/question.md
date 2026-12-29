# [Staging Promotion Blocker] Dovecot Mailbox Config: evt (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: evt (dovecot)** (`ED095`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-evt.conf`
- **Validation check:** Expects **`namespace evt`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-evt.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
