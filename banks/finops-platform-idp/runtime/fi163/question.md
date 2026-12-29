# [Post-Deploy Regression] KEDA ScaledObject: flow (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: flow (keda)** (`FI163`).

- **Host / File:** `/opt/idp/keda/flow.yaml`
- **Expected baseline:** **`name: flow-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/flow.yaml` without replacing the entire file with a stub.
- Restore **`name: flow-scale`** and confirm the configuration parses cleanly.
