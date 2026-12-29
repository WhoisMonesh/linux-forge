# [Post-Deploy Regression] LDAP OU/User LDIF: ci (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: ci (ldap)** (`IA021`).

- **Host / File:** `/etc/ldap/ldif/ci.ldif`
- **Expected baseline:** **`uid=ci,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/ci.ldif` without replacing the entire file with a stub.
- Restore **`uid=ci,ou=users`** and confirm the configuration parses cleanly.
