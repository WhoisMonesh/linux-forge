# [Staging Promotion Blocker] Kerberos Realm Config: blob (krb5)

Release automation paused promotion for **Kerberos Realm Config: blob (krb5)** (`IA074`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/krb5.conf.d/blob.conf`
- **Validation check:** Expects **`BLOB.INTERNAL`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/krb5.conf.d/blob.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
