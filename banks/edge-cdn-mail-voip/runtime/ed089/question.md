# [Staging Promotion Blocker] Dovecot Mailbox Config: data (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: data (dovecot)** (`ED089`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-data.conf`
- **Validation check:** Expects **`namespace data`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-data.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
