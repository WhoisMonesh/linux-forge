# [Post-Deploy Regression] K8s Role: pod-reader

Following the latest release window, canary verification caught a regression on **K8s Role: pod-reader** (`C076`).

- **Host / File:** `/opt/k8s/role-pod-reader.yaml`
- **Expected baseline:** **`kind: Role`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/role-pod-reader.yaml` without replacing the entire file with a stub.
- Restore **`kind: Role`** and confirm the configuration parses cleanly.
