# [Staging Promotion Blocker] Dovecot Mailbox Config: iam (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: iam (dovecot)** (`ED112`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-iam.conf`
- **Validation check:** Expects **`namespace iam`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-iam.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
