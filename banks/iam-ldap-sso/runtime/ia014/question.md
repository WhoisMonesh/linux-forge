# [Staging Promotion Blocker] LDAP OU/User LDIF: bus (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: bus (ldap)** (`IA014`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/bus.ldif`
- **Validation check:** Expects **`uid=bus,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/bus.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
