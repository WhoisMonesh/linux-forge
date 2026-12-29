# [Staging Promotion Blocker] Dovecot Mailbox Config: cache (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: cache (dovecot)** (`ED077`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-cache.conf`
- **Validation check:** Expects **`namespace cache`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-cache.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
