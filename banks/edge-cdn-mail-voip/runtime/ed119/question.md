# [Staging Promotion Blocker] Dovecot Mailbox Config: kiosk (dovecot)

Release automation paused promotion for **Dovecot Mailbox Config: kiosk (dovecot)** (`ED119`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/dovecot/conf.d/90-kiosk.conf`
- **Validation check:** Expects **`namespace kiosk`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/dovecot/conf.d/90-kiosk.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
