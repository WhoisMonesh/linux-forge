# [Post-Deploy Regression] Argo CD Application CR for crown

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for crown** (`CI140`).

- **Host / File:** `/opt/gitops/argocd/crown.yaml`
- **Expected baseline:** **`name: crown`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/crown.yaml` without replacing the entire file with a stub.
- Restore **`name: crown`** and confirm the configuration parses cleanly.
