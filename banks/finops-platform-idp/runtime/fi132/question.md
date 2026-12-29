# [Post-Deploy Regression] KEDA ScaledObject: auto (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: auto (keda)** (`FI132`).

- **Host / File:** `/opt/idp/keda/auto.yaml`
- **Expected baseline:** **`name: auto-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/auto.yaml` without replacing the entire file with a stub.
- Restore **`name: auto-scale`** and confirm the configuration parses cleanly.
