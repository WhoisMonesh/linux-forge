# [Post-Deploy Regression] Postfix Transport Map: grpc (postfix)

Following the latest release window, canary verification caught a regression on **Postfix Transport Map: grpc (postfix)** (`ED045`).

- **Host / File:** `/etc/postfix/maps/grpc.cf`
- **Expected baseline:** **`grpc.corp.internal`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/postfix/maps/grpc.cf` without replacing the entire file with a stub.
- Restore **`grpc.corp.internal`** and confirm the configuration parses cleanly.
