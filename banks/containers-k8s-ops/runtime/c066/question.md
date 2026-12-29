# [Post-Deploy Regression] K8s StatefulSet: postgres-ss

Following the latest release window, canary verification caught a regression on **K8s StatefulSet: postgres-ss** (`C066`).

- **Host / File:** `/opt/k8s/statefulset-postgres-ss.yaml`
- **Expected baseline:** **`kind: StatefulSet`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/statefulset-postgres-ss.yaml` without replacing the entire file with a stub.
- Restore **`kind: StatefulSet`** and confirm the configuration parses cleanly.
