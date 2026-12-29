# [Post-Deploy Regression] LDAP OU/User LDIF: idx (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: idx (ldap)** (`IA051`).

- **Host / File:** `/etc/ldap/ldif/idx.ldif`
- **Expected baseline:** **`uid=idx,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/idx.ldif` without replacing the entire file with a stub.
- Restore **`uid=idx,ou=users`** and confirm the configuration parses cleanly.
