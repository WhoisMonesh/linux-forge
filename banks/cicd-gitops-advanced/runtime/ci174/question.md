# [Post-Deploy Regression] Argo CD Application CR for nova

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for nova** (`CI174`).

- **Host / File:** `/opt/gitops/argocd/nova.yaml`
- **Expected baseline:** **`name: nova`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/nova.yaml` without replacing the entire file with a stub.
- Restore **`name: nova`** and confirm the configuration parses cleanly.
