# [Post-Deploy Regression] KEDA ScaledObject: edge (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: edge (keda)** (`FI155`).

- **Host / File:** `/opt/idp/keda/edge.yaml`
- **Expected baseline:** **`name: edge-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/edge.yaml` without replacing the entire file with a stub.
- Restore **`name: edge-scale`** and confirm the configuration parses cleanly.
