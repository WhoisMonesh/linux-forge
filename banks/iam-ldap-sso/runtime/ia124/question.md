# [Staging Promotion Blocker] Kerberos Realm Config: meta (krb5)

Release automation paused promotion for **Kerberos Realm Config: meta (krb5)** (`IA124`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/meta.conf`
- **Validation check:** Expects **`META.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/meta.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
