# [Post-Deploy Regression] Kerberos Realm Config: app (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: app (krb5)** (`IA067`).

- **Host / File:** `/etc/krb5.conf.d/app.conf`
- **Expected baseline:** **`APP.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/app.conf` without replacing the entire file with a stub.
- Restore **`APP.INTERNAL`** and confirm the configuration parses cleanly.
