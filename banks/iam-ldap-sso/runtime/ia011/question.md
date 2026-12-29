# [Staging Promotion Blocker] LDAP OU/User LDIF: bill (ldap)

Release automation paused promotion for **LDAP OU/User LDIF: bill (ldap)** (`IA011`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/ldap/ldif/bill.ldif`
- **Validation check:** Expects **`uid=bill,ou=users`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/ldap/ldif/bill.ldif` in place.
- Re-verify the updated file contents and ensure no stale value remains.
