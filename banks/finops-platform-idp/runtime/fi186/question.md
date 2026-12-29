# [Post-Deploy Regression] KEDA ScaledObject: meta (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: meta (keda)** (`FI186`).

- **Host / File:** `/opt/idp/keda/meta.yaml`
- **Expected baseline:** **`name: meta-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/meta.yaml` without replacing the entire file with a stub.
- Restore **`name: meta-scale`** and confirm the configuration parses cleanly.
