# [Post-Deploy Regression] KEDA ScaledObject: gw (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: gw (keda)** (`FI170`).

- **Host / File:** `/opt/idp/keda/gw.yaml`
- **Expected baseline:** **`name: gw-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/gw.yaml` without replacing the entire file with a stub.
- Restore **`name: gw-scale`** and confirm the configuration parses cleanly.
