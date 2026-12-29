# [Post-Deploy Regression] LDAP OU/User LDIF: ha (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: ha (ldap)** (`IA047`).

- **Host / File:** `/etc/ldap/ldif/ha.ldif`
- **Expected baseline:** **`uid=ha,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/ha.ldif` without replacing the entire file with a stub.
- Restore **`uid=ha,ou=users`** and confirm the configuration parses cleanly.
