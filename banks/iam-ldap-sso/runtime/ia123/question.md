# [Post-Deploy Regression] Kerberos Realm Config: mesh (krb5)

Following the latest release window, canary verification caught a regression on **Kerberos Realm Config: mesh (krb5)** (`IA123`).

- **Host / File:** `/etc/krb5.conf.d/mesh.conf`
- **Expected baseline:** **`MESH.INTERNAL`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/krb5.conf.d/mesh.conf` without replacing the entire file with a stub.
- Restore **`MESH.INTERNAL`** and confirm the configuration parses cleanly.
