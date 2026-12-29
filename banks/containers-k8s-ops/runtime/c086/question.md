# [Post-Deploy Regression] Helm Chart Metadata: monitoring-chart

Following the latest release window, canary verification caught a regression on **Helm Chart Metadata: monitoring-chart** (`C086`).

- **Host / File:** `/opt/helm/monitoring-chart/Chart.yaml`
- **Expected baseline:** **`name: monitoring-chart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/helm/monitoring-chart/Chart.yaml` without replacing the entire file with a stub.
- Restore **`name: monitoring-chart`** and confirm the configuration parses cleanly.
