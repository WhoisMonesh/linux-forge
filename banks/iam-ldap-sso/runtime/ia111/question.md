# [Post-Deploy Regression] Kerberos Realm Config: hr (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: hr (krb5)** (`IA111`).

- **Host / File:** `/etc/krb5.conf.d/hr.conf`
- **Expected baseline:** **`HR.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/hr.conf` without replacing the entire file with a stub.
- Restore **`HR.INTERNAL`** and confirm the configuration parses cleanly.
