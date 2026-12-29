# [Staging Promotion Blocker] Kerberos Realm Config: auth (krb5)

Release automation paused promotion for **Kerberos Realm Config: auth (krb5)** (`IA069`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/auth.conf`
- **Validation check:** Expects **`AUTH.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/auth.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
