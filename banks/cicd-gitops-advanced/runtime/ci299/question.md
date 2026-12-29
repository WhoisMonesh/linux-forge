# [Post-Deploy Regression] Trivy Security Gate Config for oxide

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for oxide** (`CI299`).

- **Host / File:** `/opt/gitops/trivy/oxide.yaml`
- **Expected baseline:** **`scan target: oxide`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/oxide.yaml` without replacing the entire file with a stub.
- Restore **`scan target: oxide`** and confirm the configuration parses cleanly.
