# [Post-Deploy Regression] FinOps Budget Policy: grpc (finops)

Following the latest release window, canary verification caught a regression on **FinOps Budget Policy: grpc (finops)** (`FI293`).

- **Host / File:** `/opt/idp/finops/grpc.yaml`
- **Expected baseline:** **`team: grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/finops/grpc.yaml` without replacing the entire file with a stub.
- Restore **`team: grpc`** and confirm the configuration parses cleanly.
