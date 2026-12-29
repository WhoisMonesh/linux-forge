# [Post-Deploy Regression] KEDA ScaledObject: idx (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: idx (keda)** (`FI175`).

- **Host / File:** `/opt/idp/keda/idx.yaml`
- **Expected baseline:** **`name: idx-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/idx.yaml` without replacing the entire file with a stub.
- Restore **`name: idx-scale`** and confirm the configuration parses cleanly.
