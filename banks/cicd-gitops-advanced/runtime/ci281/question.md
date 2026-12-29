# [Post-Deploy Regression] Trivy Security Gate Config for lantern

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for lantern** (`CI281`).

- **Host / File:** `/opt/gitops/trivy/lantern.yaml`
- **Expected baseline:** **`scan target: lantern`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/lantern.yaml` without replacing the entire file with a stub.
- Restore **`scan target: lantern`** and confirm the configuration parses cleanly.
