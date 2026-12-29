# [Post-Deploy Regression] LDAP OU/User LDIF: mesh (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: mesh (ldap)** (`IA061`).

- **Host / File:** `/etc/ldap/ldif/mesh.ldif`
- **Expected baseline:** **`uid=mesh,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/mesh.ldif` without replacing the entire file with a stub.
- Restore **`uid=mesh,ou=users`** and confirm the configuration parses cleanly.
