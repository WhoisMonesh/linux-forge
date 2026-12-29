# [Post-Deploy Regression] Argo CD Application CR for mesh

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for mesh** (`CI169`).

- **Host / File:** `/opt/gitops/argocd/mesh.yaml`
- **Expected baseline:** **`name: mesh`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/mesh.yaml` without replacing the entire file with a stub.
- Restore **`name: mesh`** and confirm the configuration parses cleanly.
