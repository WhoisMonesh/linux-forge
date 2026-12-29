# [Post-Deploy Regression] LDAP OU/User LDIF: log (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: log (ldap)** (`IA058`).

- **Host / File:** `/etc/ldap/ldif/log.ldif`
- **Expected baseline:** **`uid=log,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/log.ldif` without replacing the entire file with a stub.
- Restore **`uid=log,ou=users`** and confirm the configuration parses cleanly.
