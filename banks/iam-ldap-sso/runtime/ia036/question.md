# [Post-Deploy Regression] LDAP OU/User LDIF: file (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: file (ldap)** (`IA036`).

- **Host / File:** `/etc/ldap/ldif/file.ldif`
- **Expected baseline:** **`uid=file,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/file.ldif` without replacing the entire file with a stub.
- Restore **`uid=file,ou=users`** and confirm the configuration parses cleanly.
