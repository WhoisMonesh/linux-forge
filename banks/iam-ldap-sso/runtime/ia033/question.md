# [Post-Deploy Regression] LDAP OU/User LDIF: evt (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: evt (ldap)** (`IA033`).

- **Host / File:** `/etc/ldap/ldif/evt.ldif`
- **Expected baseline:** **`uid=evt,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/evt.ldif` without replacing the entire file with a stub.
- Restore **`uid=evt,ou=users`** and confirm the configuration parses cleanly.
