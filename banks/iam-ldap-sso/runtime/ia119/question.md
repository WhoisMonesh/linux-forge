# [Post-Deploy Regression] Kerberos Realm Config: kiosk (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: kiosk (krb5)** (`IA119`).

- **Host / File:** `/etc/krb5.conf.d/kiosk.conf`
- **Expected baseline:** **`KIOSK.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/kiosk.conf` without replacing the entire file with a stub.
- Restore **`KIOSK.INTERNAL`** and confirm the configuration parses cleanly.
