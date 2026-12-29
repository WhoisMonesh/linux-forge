# [Post-Deploy Regression] Kerberos Realm Config: data (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: data (krb5)** (`IA089`).

- **Host / File:** `/etc/krb5.conf.d/data.conf`
- **Expected baseline:** **`DATA.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/data.conf` without replacing the entire file with a stub.
- Restore **`DATA.INTERNAL`** and confirm the configuration parses cleanly.
