# [Staging Promotion Blocker] LDAP OU/User LDIF: ing (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: ing (ldap)** (`IA053`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/ing.ldif`
- **Validation check:** Expects **`uid=ing,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/ing.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
