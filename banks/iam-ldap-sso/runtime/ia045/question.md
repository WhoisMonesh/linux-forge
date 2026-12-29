# [Post-Deploy Regression] LDAP OU/User LDIF: grpc (ldap)

Following the latest release window, canary verification caught a regression on **LDAP OU/User LDIF: grpc (ldap)** (`IA045`).

- **Host / File:** `/etc/ldap/ldif/grpc.ldif`
- **Expected baseline:** **`uid=grpc,ou=users`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/ldap/ldif/grpc.ldif` without replacing the entire file with a stub.
- Restore **`uid=grpc,ou=users`** and confirm the configuration parses cleanly.
