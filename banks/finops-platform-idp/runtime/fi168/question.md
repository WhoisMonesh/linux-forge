# [Post-Deploy Regression] KEDA ScaledObject: gql (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: gql (keda)** (`FI168`).

- **Host / File:** `/opt/idp/keda/gql.yaml`
- **Expected baseline:** **`name: gql-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/gql.yaml` without replacing the entire file with a stub.
- Restore **`name: gql-scale`** and confirm the configuration parses cleanly.
