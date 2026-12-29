# [Post-Deploy Regression] Argo CD Application CR for horizon

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for horizon** (`CI155`).

- **Host / File:** `/opt/gitops/argocd/horizon.yaml`
- **Expected baseline:** **`name: horizon`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/horizon.yaml` without replacing the entire file with a stub.
- Restore **`name: horizon`** and confirm the configuration parses cleanly.
