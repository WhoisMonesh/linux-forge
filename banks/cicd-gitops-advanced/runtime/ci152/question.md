# [Post-Deploy Regression] Argo CD Application CR for granite

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for granite** (`CI152`).

- **Host / File:** `/opt/gitops/argocd/granite.yaml`
- **Expected baseline:** **`name: granite`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/granite.yaml` without replacing the entire file with a stub.
- Restore **`name: granite`** and confirm the configuration parses cleanly.
