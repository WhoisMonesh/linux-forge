# [Staging Promotion Blocker] LDAP OU/User LDIF: alert (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: alert (ldap)** (`IA003`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/alert.ldif`
- **Validation check:** Expects **`uid=alert,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/alert.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
