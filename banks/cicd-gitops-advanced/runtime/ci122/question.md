# [Post-Deploy Regression] Argo CD Application CR for beta

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for beta** (`CI122`).

- **Host / File:** `/opt/gitops/argocd/beta.yaml`
- **Expected baseline:** **`name: beta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/beta.yaml` without replacing the entire file with a stub.
- Restore **`name: beta`** and confirm the configuration parses cleanly.
