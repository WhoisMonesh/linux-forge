# [Post-Deploy Regression] Trivy Security Gate Config for jade

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for jade** (`CI277`).

- **Host / File:** `/opt/gitops/trivy/jade.yaml`
- **Expected baseline:** **`scan target: jade`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/jade.yaml` without replacing the entire file with a stub.
- Restore **`scan target: jade`** and confirm the configuration parses cleanly.
