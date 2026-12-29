# [Post-Deploy Regression] Kerberos Realm Config: bus (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: bus (krb5)** (`IA076`).

- **Host / File:** `/etc/krb5.conf.d/bus.conf`
- **Expected baseline:** **`BUS.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/bus.conf` without replacing the entire file with a stub.
- Restore **`BUS.INTERNAL`** and confirm the configuration parses cleanly.
