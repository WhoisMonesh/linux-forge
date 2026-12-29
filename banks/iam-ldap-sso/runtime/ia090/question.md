# [Post-Deploy Regression] Kerberos Realm Config: db (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: db (krb5)** (`IA090`).

- **Host / File:** `/etc/krb5.conf.d/db.conf`
- **Expected baseline:** **`DB.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/db.conf` without replacing the entire file with a stub.
- Restore **`DB.INTERNAL`** and confirm the configuration parses cleanly.
