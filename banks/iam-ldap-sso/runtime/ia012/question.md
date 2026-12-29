# [Staging Promotion Blocker] LDAP OU/User LDIF: blob (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: blob (ldap)** (`IA012`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/blob.ldif`
- **Validation check:** Expects **`uid=blob,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/blob.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
