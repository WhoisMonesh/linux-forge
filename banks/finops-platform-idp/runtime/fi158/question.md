# [Post-Deploy Regression] KEDA ScaledObject: exp (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: exp (keda)** (`FI158`).

- **Host / File:** `/opt/idp/keda/exp.yaml`
- **Expected baseline:** **`name: exp-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/exp.yaml` without replacing the entire file with a stub.
- Restore **`name: exp-scale`** and confirm the configuration parses cleanly.
