# [Staging Promotion Blocker] Dovecot Mailbox Config: bak (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: bak (dovecot)** (`ED071`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-bak.conf`
- **Validation check:** Expects **`namespace bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-bak.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
