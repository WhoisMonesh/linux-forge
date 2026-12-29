# [Post-Deploy Regression] LDAP OU/User LDIF: data (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: data (ldap)** (`IA027`).

- **Host / File:** `/etc/ldap/ldif/data.ldif`
- **Expected baseline:** **`uid=data,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/data.ldif` without replacing the entire file with a stub.
- Restore **`uid=data,ou=users`** and confirm the configuration parses cleanly.
