# [Post-Deploy Regression] Kerberos Realm Config: gql (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: gql (krb5)** (`IA106`).

- **Host / File:** `/etc/krb5.conf.d/gql.conf`
- **Expected baseline:** **`GQL.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/gql.conf` without replacing the entire file with a stub.
- Restore **`GQL.INTERNAL`** and confirm the configuration parses cleanly.
