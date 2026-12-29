# [Post-Deploy Regression] Trivy Security Gate Config for cloud

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for cloud** (`CI256`).

- **Host / File:** `/opt/gitops/trivy/cloud.yaml`
- **Expected baseline:** **`scan target: cloud`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/cloud.yaml` without replacing the entire file with a stub.
- Restore **`scan target: cloud`** and confirm the configuration parses cleanly.
