# [Post-Deploy Regression] Argo CD Application CR for edge

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for edge** (`CI143`).

- **Host / File:** `/opt/gitops/argocd/edge.yaml`
- **Expected baseline:** **`name: edge`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/edge.yaml` without replacing the entire file with a stub.
- Restore **`name: edge`** and confirm the configuration parses cleanly.
