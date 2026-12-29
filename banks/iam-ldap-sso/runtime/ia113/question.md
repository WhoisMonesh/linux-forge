# [Post-Deploy Regression] Kerberos Realm Config: idx (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: idx (krb5)** (`IA113`).

- **Host / File:** `/etc/krb5.conf.d/idx.conf`
- **Expected baseline:** **`IDX.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/idx.conf` without replacing the entire file with a stub.
- Restore **`IDX.INTERNAL`** and confirm the configuration parses cleanly.
