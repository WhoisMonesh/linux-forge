# [Post-Deploy Regression] Trivy Security Gate Config for horizon

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for horizon** (`CI275`).

- **Host / File:** `/opt/gitops/trivy/horizon.yaml`
- **Expected baseline:** **`scan target: horizon`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/horizon.yaml` without replacing the entire file with a stub.
- Restore **`scan target: horizon`** and confirm the configuration parses cleanly.
