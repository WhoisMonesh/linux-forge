# [Staging Promotion Blocker] Kerberos Realm Config: log (krb5)

Release automation paused promotion for **Kerberos Realm Config: log (krb5)** (`IA120`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/log.conf`
- **Validation check:** Expects **`LOG.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/log.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
