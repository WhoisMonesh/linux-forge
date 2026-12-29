# [Post-Deploy Regression] K8s Secret: api-keys

Following the latest release window, canary verification caught a regression on **K8s Secret: api-keys** (`C064`).

- **Host / File:** `/opt/k8s/secret-api-keys.yaml`
- **Expected baseline:** **`kind: Secret`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/secret-api-keys.yaml` without replacing the entire file with a stub.
- Restore **`kind: Secret`** and confirm the configuration parses cleanly.
