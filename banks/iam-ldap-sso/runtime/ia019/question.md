# [Staging Promotion Blocker] LDAP OU/User LDIF: cert (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: cert (ldap)** (`IA019`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/cert.ldif`
- **Validation check:** Expects **`uid=cert,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/cert.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
