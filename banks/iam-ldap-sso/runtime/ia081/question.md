# [Staging Promotion Blocker] Kerberos Realm Config: cert (krb5)

Release automation paused promotion for **Kerberos Realm Config: cert (krb5)** (`IA081`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/cert.conf`
- **Validation check:** Expects **`CERT.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/cert.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
