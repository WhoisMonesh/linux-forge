# [Post-Deploy Regression] Helm Chart Metadata: gateway-chart

Following the latest release window, canary verification caught a regression on **Helm Chart Metadata: gateway-chart** (`C100`).

- **Host / File:** `/opt/helm/gateway-chart/Chart.yaml`
- **Expected baseline:** **`name: gateway-chart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/helm/gateway-chart/Chart.yaml` without replacing the entire file with a stub.
- Restore **`name: gateway-chart`** and confirm the configuration parses cleanly.
