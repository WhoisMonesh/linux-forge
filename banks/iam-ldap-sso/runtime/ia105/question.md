# [Post-Deploy Regression] Kerberos Realm Config: git (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: git (krb5)** (`IA105`).

- **Host / File:** `/etc/krb5.conf.d/git.conf`
- **Expected baseline:** **`GIT.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/git.conf` without replacing the entire file with a stub.
- Restore **`GIT.INTERNAL`** and confirm the configuration parses cleanly.
