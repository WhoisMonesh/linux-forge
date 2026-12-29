# [Post-Deploy Regression] Trivy Security Gate Config for origin

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for origin** (`CI298`).

- **Host / File:** `/opt/gitops/trivy/origin.yaml`
- **Expected baseline:** **`scan target: origin`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/origin.yaml` without replacing the entire file with a stub.
- Restore **`scan target: origin`** and confirm the configuration parses cleanly.
