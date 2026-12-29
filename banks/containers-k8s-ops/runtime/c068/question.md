# [Post-Deploy Regression] K8s StatefulSet: kafka-ss

Following the latest release window, canary verification caught a regression on **K8s StatefulSet: kafka-ss** (`C068`).

- **Host / File:** `/opt/k8s/statefulset-kafka-ss.yaml`
- **Expected baseline:** **`kind: StatefulSet`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/statefulset-kafka-ss.yaml` without replacing the entire file with a stub.
- Restore **`kind: StatefulSet`** and confirm the configuration parses cleanly.
