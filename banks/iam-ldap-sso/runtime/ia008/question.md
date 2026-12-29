# [Post-Deploy Regression] LDAP OU/User LDIF: auto (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: auto (ldap)** (`IA008`).

- **Host / File:** `/etc/ldap/ldif/auto.ldif`
- **Expected baseline:** **`uid=auto,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/auto.ldif` without replacing the entire file with a stub.
- Restore **`uid=auto,ou=users`** and confirm the configuration parses cleanly.
