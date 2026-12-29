# [Staging Promotion Blocker] Dovecot Mailbox Config: fin (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: fin (dovecot)** (`ED099`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-fin.conf`
- **Validation check:** Expects **`namespace fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-fin.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
