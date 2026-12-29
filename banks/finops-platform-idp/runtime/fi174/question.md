# [Post-Deploy Regression] KEDA ScaledObject: iam (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: iam (keda)** (`FI174`).

- **Host / File:** `/opt/idp/keda/iam.yaml`
- **Expected baseline:** **`name: iam-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/iam.yaml` without replacing the entire file with a stub.
- Restore **`name: iam-scale`** and confirm the configuration parses cleanly.
