# [Post-Deploy Regression] KEDA ScaledObject: adm (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: adm (keda)** (`FI126`).

- **Host / File:** `/opt/idp/keda/adm.yaml`
- **Expected baseline:** **`name: adm-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/adm.yaml` without replacing the entire file with a stub.
- Restore **`name: adm-scale`** and confirm the configuration parses cleanly.
