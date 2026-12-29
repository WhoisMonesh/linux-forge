# [Post-Deploy Regression] LDAP OU/User LDIF: kiosk (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: kiosk (ldap)** (`IA057`).

- **Host / File:** `/etc/ldap/ldif/kiosk.ldif`
- **Expected baseline:** **`uid=kiosk,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/kiosk.ldif` without replacing the entire file with a stub.
- Restore **`uid=kiosk,ou=users`** and confirm the configuration parses cleanly.
