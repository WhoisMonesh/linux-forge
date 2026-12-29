# [Post-Deploy Regression] KEDA ScaledObject: mesh (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: mesh (keda)** (`FI185`).

- **Host / File:** `/opt/idp/keda/mesh.yaml`
- **Expected baseline:** **`name: mesh-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/mesh.yaml` without replacing the entire file with a stub.
- Restore **`name: mesh-scale`** and confirm the configuration parses cleanly.
