# [Staging Promotion Blocker] Dovecot Mailbox Config: flag (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: flag (dovecot)** (`ED100`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-flag.conf`
- **Validation check:** Expects **`namespace flag`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-flag.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
