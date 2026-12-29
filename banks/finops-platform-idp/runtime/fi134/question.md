# [Post-Deploy Regression] KEDA ScaledObject: batch (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: batch (keda)** (`FI134`).

- **Host / File:** `/opt/idp/keda/batch.yaml`
- **Expected baseline:** **`name: batch-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/batch.yaml` without replacing the entire file with a stub.
- Restore **`name: batch-scale`** and confirm the configuration parses cleanly.
