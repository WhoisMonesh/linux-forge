# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: grpc (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: grpc (tmpfiles)** (`RH231`).

- **Host / File:** `/etc/tmpfiles.d/grpc.conf`
- **Expected baseline:** **`/run/grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/grpc.conf` without replacing the entire file with a stub.
- Restore **`/run/grpc`** and confirm the configuration parses cleanly.
