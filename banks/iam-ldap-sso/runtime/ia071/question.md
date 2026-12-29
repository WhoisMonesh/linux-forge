# [Post-Deploy Regression] Kerberos Realm Config: bak (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: bak (krb5)** (`IA071`).

- **Host / File:** `/etc/krb5.conf.d/bak.conf`
- **Expected baseline:** **`BAK.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/bak.conf` without replacing the entire file with a stub.
- Restore **`BAK.INTERNAL`** and confirm the configuration parses cleanly.
