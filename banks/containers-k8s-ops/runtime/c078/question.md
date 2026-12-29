# [Post-Deploy Regression] K8s HorizontalPodAutoscaler: api-hpa

Following the latest release window, canary verification caught a regression on **K8s HorizontalPodAutoscaler: api-hpa** (`C078`).

- **Host / File:** `/opt/k8s/horizontalpodautoscaler-api-hpa.yaml`
- **Expected baseline:** **`kind: HorizontalPodAutoscaler`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/k8s/horizontalpodautoscaler-api-hpa.yaml` without replacing the entire file with a stub.
- Restore **`kind: HorizontalPodAutoscaler`** and confirm the configuration parses cleanly.
