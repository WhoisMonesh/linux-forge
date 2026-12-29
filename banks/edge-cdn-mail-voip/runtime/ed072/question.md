# [Staging Promotion Blocker] Dovecot Mailbox Config: batch (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: batch (dovecot)** (`ED072`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-batch.conf`
- **Validation check:** Expects **`namespace batch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-batch.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
