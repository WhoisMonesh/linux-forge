# [Post-Deploy Regression] Kerberos Realm Config: hook (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: hook (krb5)** (`IA110`).

- **Host / File:** `/etc/krb5.conf.d/hook.conf`
- **Expected baseline:** **`HOOK.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/hook.conf` without replacing the entire file with a stub.
- Restore **`HOOK.INTERNAL`** and confirm the configuration parses cleanly.
