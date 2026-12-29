# [Staging Promotion Blocker] Dovecot Mailbox Config: arch (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: arch (dovecot)** (`ED068`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-arch.conf`
- **Validation check:** Expects **`namespace arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-arch.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
