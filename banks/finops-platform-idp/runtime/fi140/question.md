# [Post-Deploy Regression] KEDA ScaledObject: calc (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: calc (keda)** (`FI140`).

- **Host / File:** `/opt/idp/keda/calc.yaml`
- **Expected baseline:** **`name: calc-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/calc.yaml` without replacing the entire file with a stub.
- Restore **`name: calc-scale`** and confirm the configuration parses cleanly.
