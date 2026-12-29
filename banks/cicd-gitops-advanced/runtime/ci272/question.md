# [Post-Deploy Regression] Trivy Security Gate Config for granite

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for granite** (`CI272`).

- **Host / File:** `/opt/gitops/trivy/granite.yaml`
- **Expected baseline:** **`scan target: granite`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/granite.yaml` without replacing the entire file with a stub.
- Restore **`scan target: granite`** and confirm the configuration parses cleanly.
