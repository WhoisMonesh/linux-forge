# [Post-Deploy Regression] K8s NetworkPolicy: deny-all

Following the latest release window, canary verification caught a regression on **K8s NetworkPolicy: deny-all** (`C073`).

- **Host / File:** `/opt/k8s/networkpolicy-deny-all.yaml`
- **Expected baseline:** **`kind: NetworkPolicy`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/networkpolicy-deny-all.yaml` without replacing the entire file with a stub.
- Restore **`kind: NetworkPolicy`** and confirm the configuration parses cleanly.
