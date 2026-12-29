# [Post-Deploy Regression] Trivy Security Gate Config for zeta

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for zeta** (`CI246`).

- **Host / File:** `/opt/gitops/trivy/zeta.yaml`
- **Expected baseline:** **`scan target: zeta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/zeta.yaml` without replacing the entire file with a stub.
- Restore **`scan target: zeta`** and confirm the configuration parses cleanly.
