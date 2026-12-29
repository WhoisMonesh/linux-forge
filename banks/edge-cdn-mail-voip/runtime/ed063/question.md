# [Staging Promotion Blocker] Dovecot Mailbox Config: acct (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: acct (dovecot)** (`ED063`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-acct.conf`
- **Validation check:** Expects **`namespace acct`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-acct.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
