# [Post-Deploy Regression] Trivy Security Gate Config for forge

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for forge** (`CI268`).

- **Host / File:** `/opt/gitops/trivy/forge.yaml`
- **Expected baseline:** **`scan target: forge`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/forge.yaml` without replacing the entire file with a stub.
- Restore **`scan target: forge`** and confirm the configuration parses cleanly.
