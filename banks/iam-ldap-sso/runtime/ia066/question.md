# [Staging Promotion Blocker] Kerberos Realm Config: api (krb5)

Release automation paused promotion for **Kerberos Realm Config: api (krb5)** (`IA066`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/api.conf`
- **Validation check:** Expects **`API.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/api.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
