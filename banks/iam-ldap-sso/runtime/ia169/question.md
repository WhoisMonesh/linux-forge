# [Post-Deploy Regression] SSSD Domain Profile: grpc (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: grpc (sssd)** (`IA169`).

- **Host / File:** `/etc/sssd/conf.d/grpc.conf`
- **Expected baseline:** **`[domain/grpc.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/grpc.conf` without replacing the entire file with a stub.
- Restore **`[domain/grpc.internal]`** and confirm the configuration parses cleanly.
