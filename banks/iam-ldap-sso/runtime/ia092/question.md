# [Staging Promotion Blocker] Kerberos Realm Config: docs (krb5)

Release automation paused promotion for **Kerberos Realm Config: docs (krb5)** (`IA092`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/docs.conf`
- **Validation check:** Expects **`DOCS.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/docs.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
