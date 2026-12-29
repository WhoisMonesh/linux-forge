# [Post-Deploy Regression] LDAP OU/User LDIF: fed (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: fed (ldap)** (`IA035`).

- **Host / File:** `/etc/ldap/ldif/fed.ldif`
- **Expected baseline:** **`uid=fed,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/fed.ldif` without replacing the entire file with a stub.
- Restore **`uid=fed,ou=users`** and confirm the configuration parses cleanly.
