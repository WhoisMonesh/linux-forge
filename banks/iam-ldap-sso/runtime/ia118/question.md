# [Post-Deploy Regression] Kerberos Realm Config: key (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: key (krb5)** (`IA118`).

- **Host / File:** `/etc/krb5.conf.d/key.conf`
- **Expected baseline:** **`KEY.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/key.conf` without replacing the entire file with a stub.
- Restore **`KEY.INTERNAL`** and confirm the configuration parses cleanly.
