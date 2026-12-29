# [Post-Deploy Regression] Helm Chart Metadata: ingress-chart

Following the latest release window, canary verification caught a regression on **Helm Chart Metadata: ingress-chart** (`C085`).

- **Host / File:** `/opt/helm/ingress-chart/Chart.yaml`
- **Expected baseline:** **`name: ingress-chart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/helm/ingress-chart/Chart.yaml` without replacing the entire file with a stub.
- Restore **`name: ingress-chart`** and confirm the configuration parses cleanly.
