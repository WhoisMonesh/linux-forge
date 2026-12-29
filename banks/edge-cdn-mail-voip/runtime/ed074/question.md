# [Staging Promotion Blocker] Dovecot Mailbox Config: blob (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: blob (dovecot)** (`ED074`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-blob.conf`
- **Validation check:** Expects **`namespace blob`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-blob.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
