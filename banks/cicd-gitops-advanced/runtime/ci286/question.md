# [Post-Deploy Regression] Trivy Security Gate Config for matrix

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for matrix** (`CI286`).

- **Host / File:** `/opt/gitops/trivy/matrix.yaml`
- **Expected baseline:** **`scan target: matrix`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/matrix.yaml` without replacing the entire file with a stub.
- Restore **`scan target: matrix`** and confirm the configuration parses cleanly.
