# [Post-Deploy Regression] Kerberos Realm Config: bill (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: bill (krb5)** (`IA073`).

- **Host / File:** `/etc/krb5.conf.d/bill.conf`
- **Expected baseline:** **`BILL.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/bill.conf` without replacing the entire file with a stub.
- Restore **`BILL.INTERNAL`** and confirm the configuration parses cleanly.
