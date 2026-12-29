# [Post-Deploy Regression] Trivy Security Gate Config for peak

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for peak** (`CI300`).

- **Host / File:** `/opt/gitops/trivy/peak.yaml`
- **Expected baseline:** **`scan target: peak`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/peak.yaml` without replacing the entire file with a stub.
- Restore **`scan target: peak`** and confirm the configuration parses cleanly.
