# [Post-Deploy Regression] KEDA ScaledObject: cert (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: cert (keda)** (`FI143`).

- **Host / File:** `/opt/idp/keda/cert.yaml`
- **Expected baseline:** **`name: cert-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/cert.yaml` without replacing the entire file with a stub.
- Restore **`name: cert-scale`** and confirm the configuration parses cleanly.
