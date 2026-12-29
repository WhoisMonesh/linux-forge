# [Staging Promotion Blocker] LDAP OU/User LDIF: key (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: key (ldap)** (`IA056`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/key.ldif`
- **Validation check:** Expects **`uid=key,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/key.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
