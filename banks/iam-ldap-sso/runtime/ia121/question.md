# [Staging Promotion Blocker] Kerberos Realm Config: mail (krb5)

Release automation paused promotion for **Kerberos Realm Config: mail (krb5)** (`IA121`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/mail.conf`
- **Validation check:** Expects **`MAIL.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/mail.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
